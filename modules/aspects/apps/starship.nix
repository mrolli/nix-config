# Creates starship.toml; see
# https://nix-community.github.io/home-manager/options/home-manager/programs/starship.html
# https://gist.github.com/s-a-c/0e44dc7766922308924812d4c019b109#file-starship-nix/
{ lib, ... }:
{
  den.aspects.starship.homeManager =
    { config, ... }:
    let
      theme = config.theme.current;
    in
    {
      programs.starship = {
        enable = true;
        enableZshIntegration = true;
        settings = {
          "$schema" = "https://starship.rs/config-schema.json";
          add_newline = true;
          palette = "theme";
          format = lib.concatStrings [
            "$username"
            "$hostname"
            "$directory"
            "$git_branch"
            "$git_status"
            "$cmd_duration"
            "$fill"
            "$all"
            "$line_break"
            "$jobs"
            "$status"
            "$container"
            "$character"
          ];
          fill.symbol = " ";
          aws = {
            symbol = " ";
            style = "yellow";
          };

          azure = {
            disabled = false;
            format = "in [$symbol$subscription]($style) ";
            style = "blue";
          };

          character = {
            success_symbol = "[](bold green)";
            error_symbol = "[✗](bold red)";
          };

          cmd_duration = {
            format = "[󰚭 $duration]($style) ";
            show_milliseconds = false;
            min_time = 5000;
            style = "purple";
          };

          directory = {
            format = "[ $path]($style)[$read_only]($read_only_style) ";
            style = "yellow";
            truncation_length = 3;
          };

          git_branch = {
            style = "blue";
            symbol = " ";
          };

          git_metrics.disabled = true;

          git_status = {
            format = "[$ahead_behind $all_status]($style) ";
            style = "blue";
            modified = "~$count";
            deleted = "✘$count";
            up_to_date = "≡";
            untracked = "?$count";
            ahead = "⇡$count";
            behind = "⇣$count";
            diverged = "⇡$ahead_count⇣$behind_count";
            stashed = "\\$${count}";
            staged = "++$count";
            conflicted = "[](red)$count ";
          };

          golang.symbol = " ";

          hostname = {
            disabled = false;
            format = "on [$hostname]($style) ";
            ssh_symbol = " ";
            ssh_only = false;
            style = "green";
          };

          jobs = {
            symbol = " ";
            style = "red";
            number_threshold = 1;
            format = "[$symbol]($style)";
          };

          lua.symbol = " ";

          # Name only: devenv and `nix develop` shells are always "impure", and
          # the default symbol ends in two spaces.
          nix_shell = {
            symbol = " ";
            format = "via [$symbol\\($name\\)]($style) ";
          };

          nodejs = {
            symbol = " ";
            detect_extensions = [
              "mjs"
              "cjs"
              "ts"
              "mts"
              "cts"
            ];
          };

          package.symbol = "󰏗 ";
          php.symbol = "🐘";

          python = {
            symbol = " ";
            pyenv_version_name = false;
            pyenv_prefix = "";
            style = "yellow";
          };

          rust.symbol = " ";
          ruby.symbol = " ";
          terraform.format = "via [$symbol$version \\($workspace\\)]($style) ";

          username = {
            format = "[$user]($style) ";
            show_always = true;
            style_user = "orange";
          };

          # Colours from theme.name; the names are ANSI-like, so plain styles
          # such as "red" or Starship's default "bold cyan" use the theme too.
          # Accents from `muted`: morhetz's darker neutral set, the same
          # as `colors` in themes without one.
          palettes.theme = builtins.mapAttrs (_: c: "#${c}") (
            theme.colors
            // theme.muted
            // {
              cyan = theme.muted.aqua;
              white = theme.colors.fg;
            }
          );
        };
      };
    };
}
