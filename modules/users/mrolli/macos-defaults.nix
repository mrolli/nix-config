{ ... }:
{
  den.aspects.mrolli.homeManager =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      screenshotDirectory = "${config.home.homeDirectory}/Documents/Screenshots";

      # Paths below the home directory excluded from Time Machine backups.
      timeMachineExclusions = map (path: "${config.home.homeDirectory}/${path}") [
        ".ansible"
        ".ansible_async"
        ".cache"
        ".cargo"
        ".conda"
        ".colima"
        ".docker"
        ".local"
        ".npm"
        ".ollama/models"
        ".packer.d"
        ".vagrant"
        ".vagrant.d"
        "Downloads/NoBackup"
      ];

      # Scalar type flag for a single `defaults write`/`-dict-add` value, shared
      # between top-level keys and nested dict entries.
      scalarTypedValue =
        domain: key: value:
        if builtins.isBool value then
          "-bool ${if value then "true" else "false"}"
        else if builtins.isInt value then
          "-int ${toString value}"
        else if builtins.isFloat value then
          "-float ${builtins.toJSON value}"
        else if builtins.isString value then
          "-string ${lib.escapeShellArg value}"
        else
          throw "Unsupported macOS default type for ${domain}.${key}";

      writeDefaults =
        domain: settings:
        lib.concatStringsSep "\n" (
          lib.mapAttrsToList (
            key: value:
            let
              typedValue =
                if builtins.isList value && builtins.all builtins.isString value then
                  "-array ${lib.concatMapStringsSep " " lib.escapeShellArg value}"
                else if builtins.isAttrs value then
                  "-dict-add "
                  + lib.concatStringsSep " " (
                    lib.concatLists (
                      lib.mapAttrsToList (subKey: subValue: [
                        (lib.escapeShellArg subKey)
                        (scalarTypedValue domain "${key}.${subKey}" subValue)
                      ]) value
                    )
                  )
                else
                  scalarTypedValue domain key value;
            in
            "run /usr/bin/defaults write ${lib.escapeShellArg domain} ${lib.escapeShellArg key} ${typedValue}"
          ) settings
        );

      # Sandboxed apps (Safari, Mail, Word, ...) store preferences in
      # TCC-protected containers. macOS may deny these writes during
      # activation even when the terminal has Full Disk Access, so warn once
      # per domain instead of aborting the switch.
      tryWriteDefaults = domain: settings: ''
        _defaultsOk=1
        ${lib.concatMapStringsSep "\n" (line: "${line} || _defaultsOk=0") (
          lib.splitString "\n" (writeDefaults domain settings)
        )}
        [ "$_defaultsOk" = 1 ] || warnEcho ${lib.escapeShellArg "Could not write all settings for ${domain}; macOS denied access to its container."}
      '';

      lightApps =
        domains:
        if
          builtins.isList domains && builtins.all (domain: builtins.isString domain && domain != "") domains
        then
          lib.concatMapStringsSep "\n" (
            domain: tryWriteDefaults domain { NSRequiresAquaSystemAppearance = true; }
          ) domains
        else
          throw "lightApps expects a list of non-empty macOS preference domains";

      # Language and region presets for `macos.locale` (option below).
      # `@rg=<region>zzzz` is macOS's notation for a region that differs from
      # the language.
      localePresets = {
        de-CH = {
          AppleLanguages = [ "de-CH" ];
          AppleLocale = "de_CH";
        };
        en-CH = {
          AppleLanguages = [
            "en-US"
            "de-CH"
          ];
          AppleLocale = "en_US@rg=chzzzz";
        };
      };
    in
    {
      # Language and region formats, chosen per host. Hosts default to Swiss
      # German; a host aspect sets `homeManager.macos.locale = "en-CH"` for an
      # English UI with Swiss region formats (dates, numbers, CHF).
      options.macos.locale = lib.mkOption {
        type = lib.types.enum (builtins.attrNames localePresets);
        default = "de-CH";
        description = ''
          macOS language and region: `de-CH` for Swiss German everywhere,
          `en-CH` for an English UI with Swiss region formats.
        '';
      };

      config = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
        # I'm a nvim user, I want the Escape key nearby!
        services.macos-remap-keys = {
          enable = true;
          keyboard.Capslock = "Escape";
        };

        home.activation.macosDefaults = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
          # Applications that shall always use the light mode.
          ${lightApps [
            "com.apple.Mail"
            "com.microsoft.Word"
          ]}


          # Language and region formats; takes effect after logging out.
          ${writeDefaults "NSGlobalDomain" (
            localePresets.${config.macos.locale}
            // {
              AppleMeasurementUnits = "Centimeters";
              AppleMetricUnits = true;
              AppleTemperatureUnit = "Celsius";
              AppleICUForce24HourTime = true;
              # Monday
              AppleFirstWeekday.gregorian = 2;
            }
          )}

          # Settings in Global Domain
          ${writeDefaults "NSGlobalDomain" {
            # Set system appearance theme to dark mode
            AppleInterfaceStyle = "Dark";

            # Always show scrollbar by default; OS default: Automatic
            AppleShowScrollBars = "Always";

            # Expand save panel by default
            NSNavPanelExpandedStateForSaveMode = true;
            NSNavPanelExpandedStateForSaveMode2 = true;

            # Expand print panel by default
            PMPrintingExpandedStateForPrint = true;
            PMPrintingExpandedStateForPrint2 = true;

            # Save to disk (not to iCloud) by default
            NSDocumentSaveNewDocumentsToCloud = false;

            # Disable a lot auto-correction stuff; default: absent
            NSAutomaticCapitalizationEnabled = false;
            NSAutomaticDashSubstitutionEnabled = false;
            NSAutomaticInlinePredictionEnabled = false;
            NSAutomaticPeriodSubstitutionEnabled = false;
            NSAutomaticQuoteSubstitutionEnabled = false;
            NSAutomaticSpellingCorrectionEnabled = false;
            NSAutomaticTextCompletionEnabled = true;

            # Enable spring loading for directories
            #"com.apple.springing".enabled = true;

            # Remove the spring loading delay for directories
            #"com.apple.springing".delay = 0.1;
            # Trackpad: Disable natural scroll direction; OS default: true

            "com.apple.swipescrolldirection" = false;

            # Turn F1, F2, ... to standard function keys. Use function key to get the function key
            # to get the special function like volume and brightness control; OS default: false
            "com.apple.keyboard.fnState" = true;

            # Set a blazingly fast keyboard repeat rate, and make it happen more quickly.
            # (The KeyRepeat option requires logging out and back in to take effect.)
            InitialKeyRepeat = 20;
            KeyRepeat = 1;
          }}


          # Screen Captures
          run /bin/mkdir -p ${lib.escapeShellArg screenshotDirectory}
          ${writeDefaults "com.apple.screencapture" {
            # Save screenshots to Documents folder; OS default: Desktop
            location = screenshotDirectory;

            # Save screenshots in PNG format (other options: BMP, GIF, JPG, PDF, TIFF)
            type = "png";

            # Disable shadow in screenshots
            disable-shadow = true;
          }}

          # Desktop Service
          ${writeDefaults "com.apple.desktopservices" {
            # Avoid creating .DS_Store files on network volumes and thumb drives
            DSDontWriteUSBStores = true;
            DSDontWriteNetworkStores = true;
          }}


          # Finder Settings
          ${writeDefaults "com.apple.finder" {
            # Sync the Documents folder automatically to the iCloud Drive
            FXICloudDriveDesktop = true;

            # Sync the Desktop folder automatically to the iCloud Drive
            FXICloudDriveDocuments = true;

            # Set the default location for new Finder windows
            # For Desktop paths, use `PfDe` and `file://${config.home.homeDirectory}/Desktop/`
            # For Home folder, use `PfHm` and `file://${config.home.homeDirectory}/`
            # For other paths, use `PfLo` and `file:///full/path/here/`
            #NewWindowTarget -string "PfDe"
            #NewWindowTargetPath -string "file://${config.home.homeDirectory}/Desktop/"
            NewWindowTarget = "PfLo";
            NewWindowTargetPath = "file://${config.home.homeDirectory}/Downloads/";

            # Disable window animations and Get Info animations; required by yabai
            DisableAllAnimations = true;

            # Show icons for hard drives, servers, and removable media on the desktop
            ShowExternalHardDrivesOnDesktop = true;
            ShowHardDrivesOnDesktop = true;
            ShowMountedServersOnDesktop = true;
            ShowRemovableMediaOnDesktop = true;

            # Show hidden files by default
            #AppleShowAllFiles  = true;

            # Show all filename extensions
            AppleShowAllExtensions = true;

            # Keep folders on top when sorting by name
            "_FXSortFoldersFirst" = true;
            "_FXSortFoldersFirstOnDesktop" = true;

            # Show path bar
            "ShowPathbar" = true;

            # Show status bar
            "ShowStatusBar" = true;

            # Allow text selection in Quick Look
            QLEnableTextSelection = true;

            # Display full POSIX path as Finder window title
            #_FXShowPosixPathInTitle = true;

            # When performing a search, search the current folder by default
            FXDefaultSearchScope = "SCcf";

            # Disable the warning when changing a file extension
            FXEnableExtensionChangeWarning = false;

            # Use column view in all Finder windows by default
            # Four-letter codes for the other view modes: `icnv`, `Nlsv`, `clmv`, `Flwv`
            FXPreferredViewStyle = "clmv";

            # Disable the warning before emptying the Trash
            WarnOnEmptyTrash = false;

            # Empty Trash securely by default
            EmptyTrashSecurely = true;

          }}
          # Show the ~/Library folder
          run /usr/bin/chflags nohidden ~/Library

          # Enable snap-to-grid for icons on the desktop and in other icon views
          #run /usr/libexec/PlistBuddy -c "Set :DesktopViewSettings:IconViewSettings:arrangeBy grid" ${config.home.homeDirectory}/Library/Preferences/com.apple.finder.plist
          #run /usr/libexec/PlistBuddy -c "Set :FK_StandardViewSettings:IconViewSettings:arrangeBy grid" ${config.home.homeDirectory}/Library/Preferences/com.apple.finder.plist
          #run /usr/libexec/PlistBuddy -c "Set :StandardViewSettings:IconViewSettings:arrangeBy grid" ${config.home.homeDirectory}/Library/Preferences/com.apple.finder.plist

          # Set the size of icons on the desktop and in other icon views
          #run /usr/libexec/PlistBuddy -c "Set :DesktopViewSettings:IconViewSettings:iconSize 64" ${config.home.homeDirectory}/Library/Preferences/com.apple.finder.plist
          #run /usr/libexec/PlistBuddy -c "Set :FK_StandardViewSettings:IconViewSettings:iconSize 64" ${config.home.homeDirectory}/Library/Preferences/com.apple.finder.plist
          #run /usr/libexec/PlistBuddy -c "Set :StandardViewSettings:IconViewSettings:iconSize 64" ${config.home.homeDirectory}/Library/Preferences/com.apple.finder.plist


          # Dock, Dashboard, and Hot Corners                                            #
          ${writeDefaults "com.apple.dock" {

            # Dock position; left, bottom, right
            orientation = "left";

            # Automatically hide the Dock and disable Dock animation
            autohide = true;
            "autohide-time-modifier" = 0;
            "autohide-delay" = 0;

            # Set the icon size of Dock items
            tilesize = 36;

            # Speed up Mission Control animations
            "expose-animation-duration" = 0.15;

            # Make Dock icons of hidden applications translucent
            showhidden = true;

            # Trackpad: Enable App Exposé gesture; OS default: false
            showAppExposeGestureEnabled = true;

            # Do not show recent open applications
            "show-recents" = false;

            # Do not rearrange Spaces based on most recent use
            "mru-spaces" = false;

            # Hot corners
            # Possible values:
            #  0: no-op
            #  2: Mission Control
            #  3: Show application windows
            #  4: Desktop
            #  5: Start screen saver
            #  6: Disable screen saver
            #  7: Dashboard
            # 10: Put display to sleep
            # 11: Launchpad
            # 12: Notification Center
            # Bottom right screen corner → Mission Control
            #wvous-br-corner = 2;
            #wvous-br-modifier = 0;
            # Top right screen corner → Put display to sleep
            #wvous-tr-corner = 10;
            #wvous-tr-modifier = 0;
            # Bottom left screen corner → Desktop
            #wvous-bl-corner = 4;
            #wvous-bl-modifier = 0;
          }}


          # Trackpad, mouse, keyboard, Bluetooth accessories, and input
          ${writeDefaults "com.apple.AppleMultitouchTrackpad" {
            # Trackpad: Click pressure medium (0 light, 1 medium, 2 firm) for
            # click and force click; quiet clicking (ActuationStrength 0)
            FirstClickThreshold = 0;
            SecondClickThreshold = 0;
            ActuationStrength = 0;

            # Trackpad: Enable tap to click; OS default: false
            Clicking = true;
          }}
          ${writeDefaults "com.apple.driver.AppleBluetoothMultitouch.trackpad" {
            # Magic Trackpad: same click pressure and quiet clicking
            FirstClickThreshold = 2;
            SecondClickThreshold = 2;
            ActuationStrength = 0;

            # Trackpad: Enable tap to click; OS default: false
            Clicking = true;
          }}

          # Show text input menu in menu bar
          ${writeDefaults "com.apple.TextInputMenu" {
            visible = true;
          }}



          # Safari Settings
          ${tryWriteDefaults "com.apple.Safari" {
            # Restore browsing session at launch
            AlwaysRestoreSessionAtLaunch = true;

            # Always show the tab bar
            AlwaysShowTabBar = true;

            # Show overlay status bar
            ShowOverlayStatusBar = true;

            # Show the favorites bar
            ShowFavoritesBar-v2 = false;

            # Set default search eingine to DuckDuckGo, in private surfing mode too
            SearchProviderIdentifier = "com.duckduckgo";
            SearchProviderShortName = "DuckDuckGo";
            PrivateSearchEngineUsesNormalSearchEngineToggle = true;

            # Do not preload top hits in serach bar
            PreloadTopHit = false;

            # Open new windows and tabs with the start page
            NewWindowBehavior = 4;
            NewTabBehavior = 4;
            NewTabPageSetByUserGesture = true;

            # Set HomePage to an empty string
            HomePage = "about:blank";

            # Enable the Developer menu in Safari
            IncludeDevelopMenu = true;
            DeveloperMenuVisibility = true;
            WebKitDeveloperExtrasEnabledPreferenceKey = true;

            # Disable AutoFill
            #AutoFillFromAddressBook = false;
            AutoFillPasswords = true;
            #AutoFillCreditCardData = false;
            #AutoFillMiscellaneousForms = false;

            # Disable "Correct Spelling Automatically"
            WebAutomaticSpellingCorrectionEnabled = false;

            # Enable “Do Not Track”
            SendDoNotTrackHTTPHeader = true;

            # Warn about fraudulent websites
            WarnAboutFraudulentWebsites = true;

            # Update extensions automatically
            InstallExtensionUpdatesAutomatically = true;
          }}
          ${tryWriteDefaults "com.apple.Safari.SandboxBroker" {
            ShowDevelopMenu = true;
          }}


          # Time Machine Settings
          ${writeDefaults "com.apple.TimeMachine" {
            # Prevent Time Machine from prompting to use new hard drives as backup volume
            DoNotOfferNewDisksForBackup = true;
          }}

          # Time Machine exclusions. backupd reads `SkipPaths` only from
          # /Library/Preferences, so the user-domain key had no effect.
          # Sticky exclusions (an xattr on the item) need no root, but do not
          # show up in System Settings; check with `tmutil isexcluded <path>`.
          # Missing paths are skipped and picked up by a later switch.
          for excluded in ${lib.escapeShellArgs timeMachineExclusions}; do
            if [ -e "$excluded" ]; then
              run /usr/bin/tmutil addexclusion "$excluded"
            fi
          done
          # Drop the ineffective user-domain key written by earlier switches.
          if /usr/bin/defaults read com.apple.TimeMachine SkipPaths >/dev/null 2>&1; then
            run /usr/bin/defaults delete com.apple.TimeMachine SkipPaths
          fi

          # Disable local Time Machine backups
          #run tmutil disablelocal


          # Printing
          ${writeDefaults "com.apple.print.PrintingPrefs" {
            # Automatically quit printer app once the print jobs complete
            "Quit When Finished" = true;
          }}


          # Activity Monitor
          ${writeDefaults "com.apple.ActivityMonitor" {
            # Show the main window when launching Activity Monitor
            OpenMainWindow = true;

            # Show all processes in Activity Monitor
            ShowCategory = 0;
          }}


          # Messages Settings
          ${writeDefaults "com.apple.messageshelper.MessageController" {
            # Disable smart quote substitution and spell checking in the message input line
            SOInputLineSettings = {
              automaticQuoteSubstitutionEnabled = false;
              continuousSpellCheckingEnabled = false;
            };
          }}

          # App Store
          ${writeDefaults "com.apple.appstore" {
            # Disable in-app rating requests from apps downloaded from the App Store.
            InAppReviewEnabled = false;
          }}
        '';
      };
    };
}
