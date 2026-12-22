# @doc id=zsh target=docs/apps/zsh.md
# Install and configure zsh using [Home Manager]
# [Home Manager]: <https://nix-community.github.io/home-manager/options/home-manager/programs/zsh.html>
#
# The aspect configures Home Manager on every supported platform. The
# system-level `programs.zsh.enable` (NixOS and Darwin) comes from
# `den.batteries.user-shell "zsh"` on the user. User configuration lives under
# XDG config; history and completion caches live under XDG data/cache paths.
#
# ## Usage
#
# ### Aliases
#
# The aspect defines shared aliases and adds the Darwin-only `u` shortcut for
# `darwin-switch-summary`.
#
# ### Vi mode
#
# zsh-vi-mode provides Vim-style command-line editing. Press `Esc` to enter
# normal mode. fzf-tab is loaded after vi mode and before syntax highlighting.
#
# Completion initialization and extra completion definitions must be loaded
# before `compinit`; the aspect sets their XDG cache paths explicitly.
#
# ### Integrations
#
# The aspect loads `op` and Terraform completions only when those commands are
# available. On Darwin it also loads the macOS helper functions. Personal
# completions and scripts are supplied by the personal-scripts aspect.
# @enddoc
{ ... }:
let
  homeModule =
    {
      config,
      pkgs,
      lib,
      ...
    }:
    let
      lessBold = (import ../../_lib/themes/hex.nix).rgb config.theme.current.colors.accent;
    in
    {
      programs.zsh = {
        enable = true;
        autocd = true;

        # Move zsh's config files out of $HOME into XDG_CONFIG_HOME,
        # matching the old zshenv's `ZDOTDIR=$XDG_CONFIG_HOME/zsh`.
        dotDir = "${config.xdg.configHome}/zsh";

        enableCompletion = true;
        autosuggestion = {
          enable = true;
          strategy = [ "history" ];
        };

        syntaxHighlighting.enable = true;
        syntaxHighlighting.highlighters = [
          "brackets"
        ];
        # Comments in the theme's gray, as in Neovim; the default
        # `fg=black,bold` is barely visible in some themes. Other styles keep
        # the terminal's ANSI colours.
        syntaxHighlighting.styles.comment = "fg=#${config.theme.current.colors.gray}";
        # fastSyntaxHighlighting.enable = true;

        # bashcompinit enables bash-style `complete -C ...` completions
        # (used by Terraform); compinit's cache moves under XDG_CACHE_HOME,
        # matching the old completion.zsh.
        completionInit = ''
          autoload -U bashcompinit && bashcompinit
          autoload -U compinit && compinit -d "${config.xdg.cacheHome}/zsh/zcompdump"
        '';

        # Keep plenty of history, deduplicated, written incrementally, but
        # not shared live between sessions.
        history = {
          size = 100000;
          save = 100000;
          path = "${config.xdg.dataHome}/zsh/zhistory";
          append = true;
          share = false;
          extended = true;
          expireDuplicatesFirst = true;
          ignoreDups = true;
          ignoreAllDups = true;
          findNoDups = true;
          ignoreSpace = true;
          saveNoDups = true;
        };

        # INC_APPEND_HISTORY_TIME/NO_BEEP have no dedicated home-manager
        # option; add them alongside the options `history` above derives.
        setOptions = [
          "INC_APPEND_HISTORY_TIME"
          "NO_BEEP"
        ];

        shellAliases = {
          # Alias vi to nvim as Homebrew manages vi to be a symlink to
          # vim as long vim is still installed
          vi = "$EDITOR";
          vim = "$EDITOR";

          # Always enable colors for *grep outputs
          grep = "grep --color=auto";
          fgrep = "fgrep --color=auto";
          egrep = "egrep --color=auto";

          # Use bat by default for cat
          cat = "bat --paging=never";

          # Enable simple aliases to be sudo'ed. ("sudone"?)
          # http://www.gnu.org/software/bash/manual/bashref.html#Aliases says: "If the
          # last character of the alias value is a space or tab character, then the next
          # command word following the alias is also checked for alias expansion."
          sudo = "sudo ";

          # Print each PATH entry on a separate line
          path = "echo -e \${PATH//:/\\\\n}";
          fpath = "echo -e \${FPATH//:/\\\\n}";

          # IP addresses
          myip = "dig +short myip.opendns.com @resolver1.opendns.com";
          localip = "ipconfig getifaddr en0";

          # Some weather forecast aliases, because fun
          wetter_burgdorf = "curl http://wttr\.in/burgdorf";
          wetter_bern = "curl http://wttr\.in/bern";
          wetter_burgdorf2 = "curl http://v2.wttr\.in/burgdorf";
          wetter_bern2 = "curl http://v2.wttr\.in/bern";

          # Some GitHub copilot aliases if gh is available
          ghe = "GH_HOST=github.unibe.ch gh";

          # Workaround hack for gh in devenv that causes escape sequence to bleed
          # into the terminal
          gh = "TERM=screen command gh";
        }
        // (
          if pkgs.stdenv.hostPlatform.isLinux then
            { }
          else
            {
              # Easy build nix config
              u = "darwin-switch-summary";
            }
        );

        plugins = [
          {
            # Full vi mode: `bindkey -v`, surround text objects, and mode
            # indication, matching the old `jeffreytse/zsh-vi-mode` zinit
            # plugin. ZVM_* variables must be set before the plugin loads.
            name = "zsh-vi-mode";
            src = pkgs.zsh-vi-mode;
            file = "share/zsh-vi-mode/zsh-vi-mode.plugin.zsh";
          }
        ];

        initContent = lib.mkMerge [
          (lib.mkOrder 560 ''
            # zsh-completions: extra completion definitions
            # (zsh-users/zsh-completions), must be on $fpath before compinit.
            fpath=(${pkgs.zsh-completions}/share/zsh/site-functions $fpath)

            # https://thevaluable.dev/zsh-completion-guide-examples/
            _comp_options+=(globdots) # with hidden files
            zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
            zstyle ':completion:*' completer _extensions _complete
            zstyle ':completion:*' menu no
            zstyle ':completion:*' use-cache on
            zstyle ':completion:*' cache-path "${config.xdg.cacheHome}/zsh/.zcompcache"
            zstyle ':completion:*:warnings' format ' %F{red}-- no matches found --%f'
            zstyle ':completion:*:default' list-colors ''${(s.:.)LS_COLORS}
            zstyle ':completion:*' squeeze-slashes true
            zstyle ':completion:*' complete-options true
            zstyle ':completion:*' rehash true
            # Take fzf's colours (apps/fzf.nix) from FZF_DEFAULT_OPTS.
            zstyle ':fzf-tab:*' use-fzf-default-opts yes
            zstyle ':fzf-tab:complete:cd:*' fzf-preview 'LS_COLORS= eza -1 --color=always --icons=always --group-directories-first $realpath'
          '')

          (lib.mkOrder 600 ''
            # fzf-tab: fuzzy tab-completion menu (Aloxaf/fzf-tab). Its README
            # wants it after compinit (570) and before widget-wrapping
            # plugins such as zsh-autosuggestions (700). fzf's own
            # completion.zsh, sourced later, keeps `**<Tab>` and hands plain
            # Tab to fzf-tab via `fzf_default_completion`.
            source ${pkgs.zsh-fzf-tab}/share/fzf-tab/fzf-tab.plugin.zsh
          '')

          (lib.mkOrder 800 ''
            ZVM_VI_SURROUND_BINDKEY='s-prefix'
            ZVM_INIT_MODE=sourcing
            KEYTIMEOUT=1
          '')

          ''
            # Values that must be computed at shell start (not static Nix
            # values): macOS pre-sets LSCOLORS which would otherwise shadow
            # LS_COLORS.
            unset LSCOLORS
            # Bold text in less (man pages read with bat use their own colours)
            # in the theme's accent; needs a real ESC, hence $'…'.
            export LESS_TERMCAP_md=$'\e[1;38;2;${lessBold}m'

            # Search history with Up/Down based on what's already typed on
            # the prompt line. Bound after zsh-vi-mode loads (order 900) so
            # its own arrow-key bindings don't win.
            bindkey "^[[A" history-beginning-search-backward
            bindkey "^[[B" history-beginning-search-forward

            # 1Password CLI + Terraform completions, kept from the old
            # config; both are Homebrew-managed (see homebrew.nix).
            if command -v op &>/dev/null; then
              eval "$(op completion zsh)"
              compdef _op op
            fi
            if command -v terraform &>/dev/null; then
              complete -C "$(command -v terraform)" terraform
            fi

            if command -v devenv &>/dev/null 2>&1; then
              eval "$(devenv hook zsh)"
            fi

            source ${zsh/functions.zsh}
          ''

          (lib.optionalString pkgs.stdenv.hostPlatform.isDarwin ''

            # macOS-only helper functions, ported from the
            # mrolli/zsh-macos-goodies zinit plugin.
            source ${zsh/macos-goodies.zsh}
          '')
        ];
      };
    };
in
{
  den.aspects.zsh = {
    homeManager = homeModule;
  };
}
