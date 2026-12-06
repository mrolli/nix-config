# @doc id=personal-scripts target=docs/apps/personal-scripts.md
# Install and deploy the repository's personal command-line scripts.
#
# Shared scripts are declared in `modules/aspects/files/scripts/common/`; macOS
# scripts live in `darwin/`. Each script is linked as an executable in
# Home Manager's `xdg.binHome`. Put shared runtime dependencies in the common
# package list and platform-only dependencies in the matching platform block.
#
# `darwin-switch-summary` is built with `writeShellApplication` and reads the
# repository's `scripts/darwin-switch-summary.sh`. The Git identity helper
# changes only local repository config and must be run inside a Git worktree.
# The aspect includes 1Password because some scripts call `op`.
#
# See [Home Manager file deployment options] for the `home.file` mechanism.
#
# [Home Manager file deployment options]: <https://nix-community.github.io/home-manager/options/home-manager/home.html#opt-home.file>
# @enddoc
# Personal scripts managed and deployed by this configuration.
# `op` for the LEGO scripts comes from the included onepassword aspect.
{ den, ... }:
{
  den.aspects.personal-scripts.includes = [ den.aspects.onepassword ];

  den.aspects.personal-scripts.homeManager =
    {
      config,
      pkgs,
      lib,
      ...
    }:
    let
      darwinSwitchSummary = pkgs.writeShellApplication {
        name = "darwin-switch-summary";
        runtimeInputs = with pkgs; [
          nix
          jq
          coreutils
          gnugrep
          gnused
        ];
        text = builtins.readFile ../../../scripts/darwin-switch-summary.sh;
      };
      # scheme-small lacks collection-fontsrecommended, so add it.
      pdfTex = pkgs.texliveSmall.withPackages (ps: [ ps.collection-fontsrecommended ]);
    in
    lib.mkMerge [
      # LEGO related CLI scripts
      {
        home.packages = with pkgs; [
          curl
          jq
        ];

        home.file."${config.xdg.binHome}/lego_print_storage_labels" = {
          source = ../files/scripts/common/lego_print_storage_labels;
          executable = true;
        };
        home.file."${config.xdg.binHome}/lego_set_infos" = {
          source = ../files/scripts/common/lego_set_infos;
          executable = true;
        };
        home.file."${config.xdg.binHome}/lego_set_search" = {
          source = ../files/scripts/common/lego_set_search;
          executable = true;
        };
      }

      {
        home.packages =
          with pkgs;
          [
            curl
            jq
            coreutils
            ffmpeg-headless
            gawk
            git
            git-filter-repo
            gh
            # ncurses also ships terminfo for ghostty; let ghostty's own entry win.
            (lib.lowPrio ncurses)
            openssl
            pandoc
            pdfTex
            chafa
          ]
          ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [
            pkgs.util-linux
          ];

        home.file."${config.xdg.binHome}/2pdf" = {
          source = ../files/scripts/common/2pdf;
          executable = true;
        };
        home.file."${config.xdg.binHome}/check_certificate_expiry" = {
          source = ../files/scripts/common/check_certificate_expiry.sh;
          executable = true;
        };
        home.file."${config.xdg.binHome}/colors-tmux" = {
          source = ../files/scripts/common/colors-tmux;
          executable = true;
        };
        home.file."${config.xdg.binHome}/termtester" = {
          source = ../files/scripts/common/termtester;
          executable = true;
        };
        home.file."${config.xdg.binHome}/init-ansible-project" = {
          source = ../files/scripts/common/init-ansible-project;
          executable = true;
        };
        home.file."${config.xdg.binHome}/renumber-files" = {
          source = ../files/scripts/common/renumber-files;
          executable = true;
        };
        home.file."${config.xdg.binHome}/media-concatenate" = {
          source = ../files/scripts/common/media-concatenate;
          executable = true;
        };
        home.file."${config.xdg.binHome}/trim-video" = {
          source = ../files/scripts/common/trim-video;
          executable = true;
        };
        home.file."${config.xdg.binHome}/video-convert-to-hevc" = {
          source = ../files/scripts/common/video-convert-to-hevc;
          executable = true;
        };
        home.file."${config.xdg.binHome}/playtube" = {
          source = ../files/scripts/common/playtube;
          executable = true;
        };
        home.file."${config.xdg.binHome}/rename-files" = {
          source = ../files/scripts/common/rename-files;
          executable = true;
        };
        home.file."${config.xdg.binHome}/git-use-unibe-identity" = {
          source = ../files/scripts/common/git-use-unibe-identity;
          executable = true;
        };
        home.file."${config.xdg.binHome}/git-rename-github-default-branch" = {
          source = ../files/scripts/common/git-rename-github-default-branch;
          executable = true;
        };
        home.file."${config.xdg.binHome}/git-forget-path" = {
          source = ../files/scripts/common/git-forget-path;
          executable = true;
        };
      }

      (lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
        home.packages = with pkgs; [
          darwinSwitchSummary
          openssh
          rsync
        ];

        home.file = {
          "${config.xdg.binHome}/music" = {
            source = ../files/scripts/darwin/music;
            executable = true;
          };
          "${config.xdg.binHome}/tytplay" = {
            source = ../files/scripts/darwin/tytplay;
            executable = true;
          };
          "${config.xdg.binHome}/backup-job-on-gimli" = {
            source = ../files/scripts/darwin/backup-job-on-gimli;
            executable = true;
          };
          "${config.xdg.binHome}/sync-to-gimli" = {
            source = ../files/scripts/darwin/sync-to-gimli;
            executable = true;
          };
        };

        programs.zsh.siteFunctions._music = builtins.readFile ../apps/zsh/completions/_music;
        programs.zsh.initContent = ''
          compdef _music music
        '';
      })
    ];
}
