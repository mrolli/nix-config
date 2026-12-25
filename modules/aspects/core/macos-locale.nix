# macOS language and region option for every Home Manager user.
#
# Hosts choose the locale (`homeManager.macos.locale = "en-CH";`); user
# aspects apply it with `defaults write`, reading the resolved preset from
# the read-only `config.macos.localeDefaults`. Declared here rather than in a
# user aspect, so a host setting it does not fail for other users.
{ ... }:
let
  # `@rg=<region>zzzz` is macOS's notation for a region that differs from the
  # language.
  presets = {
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
  den.aspects.macos-locale.homeManager =
    { config, lib, ... }:
    {
      options.macos = {
        locale = lib.mkOption {
          type = lib.types.enum (builtins.attrNames presets);
          default = "de-CH";
          description = ''
            macOS language and region: `de-CH` for Swiss German everywhere,
            `en-CH` for an English UI with Swiss region formats.
          '';
        };
        localeDefaults = lib.mkOption {
          type = lib.types.attrs;
          readOnly = true;
          description = "NSGlobalDomain defaults for the chosen macos.locale.";
        };
      };

      config.macos.localeDefaults = presets.${config.macos.locale};
    };
}
