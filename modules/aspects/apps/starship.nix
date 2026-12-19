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
          # Accents come from the normal terminal colours 1-6: the darker
          # neutral set in morhetz themes, the same as `colors` in others.
          palettes.theme = builtins.mapAttrs (_: c: "#${c}") (
            theme.colors
            // {
              red = builtins.elemAt theme.ansi 1;
              green = builtins.elemAt theme.ansi 2;
              yellow = builtins.elemAt theme.ansi 3;
              blue = builtins.elemAt theme.ansi 4;
              purple = builtins.elemAt theme.ansi 5;
              aqua = builtins.elemAt theme.ansi 6;
              cyan = builtins.elemAt theme.ansi 6;
              # Not a terminal colour; morhetz has a darker one.
              orange = theme.palette.neutral_orange or theme.colors.orange;
              white = theme.colors.fg;
            }
          );
        };
      };
    };
}
