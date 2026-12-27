# @doc id=personal-scripts target=docs/apps/personal-scripts.md
# Install and deploy the repository's personal command-line scripts.
#
# Shared scripts are declared in `modules/aspects/files/scripts/common/`; macOS
# scripts live in `darwin/`. Bash scripts are packaged with
# `writeShellApplication` and carry their dependencies as `runtimeInputs`, so
# helper tools such as GNU coreutils or gawk do not shadow the macOS tools in
# interactive shells. `bashOptions = [ ]` keeps the scripts' own error
# handling instead of strict mode. The zsh script `music` gets its tools via a
# `makeWrapper` PATH prefix; the remaining zsh and sh scripts need only system
# tools and are linked into Home Manager's `xdg.binHome`.
#
# Only tools also used interactively (chafa, curl, ffmpeg, openssl, pandoc,
# rsync) are installed globally. `git`, `gh` and `jq` come from their own aspects as
# well as the scripts' inputs. `op` comes from the included 1Password aspect;
# `mpv` and `yt-dlp` come from the media role, which includes this aspect.
#
# `darwin-switch-summary` reads the repository's
# `scripts/darwin-switch-summary.sh`. The Git identity helper changes only
# local repository config and must be run inside a Git worktree.
#
# See [writeShellApplication] and [Home Manager file deployment options].
#
# [writeShellApplication]: <https://nixos.org/manual/nixpkgs/stable/#trivial-builder-writeShellApplication>
# [Home Manager file deployment options]: <https://nix-community.github.io/home-manager/options/home-manager/home.html#opt-home.file>
# @enddoc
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
      common = ../files/scripts/common;
      darwin = ../files/scripts/darwin;

      # Bash script with its dependencies prefixed to PATH. Strict mode stays
      # off; the scripts check their own errors.
      bashScript =
        name: file: runtimeInputs:
        pkgs.writeShellApplication {
          inherit name runtimeInputs;
          bashOptions = [ ];
          text = builtins.readFile file;
        };

      # scheme-small lacks collection-fontsrecommended, so add it.
      pdfTex = pkgs.texliveSmall.withPackages (ps: [ ps.collection-fontsrecommended ]);

      # `column` is part of macOS; Linux needs util-linux.
      column = lib.optionals pkgs.stdenv.hostPlatform.isLinux [ pkgs.util-linux ];

      # zsh script with fzf and GNU shuf on PATH.
      music =
        pkgs.runCommand "music"
          {
            nativeBuildInputs = [ pkgs.makeWrapper ];
          }
          ''
            install -Dm755 ${darwin}/music $out/libexec/music
            makeWrapper $out/libexec/music $out/bin/music \
              --prefix PATH : ${
                lib.makeBinPath [
                  pkgs.fzf
                  pkgs.coreutils
                ]
              }
          '';
    in
    lib.mkMerge [
      {
        # Tools used interactively as well as by the scripts.
        home.packages =
          (with pkgs; [
            chafa
            curl
            ffmpeg-headless
            openssl
            pandoc
          ])
          ++ (with pkgs; [
            (bashScript "2pdf" "${common}/2pdf" [
              pandoc
              pdfTex
            ])
            (bashScript "check_certificate_expiry" "${common}/check_certificate_expiry.sh" [
              coreutils
              openssl
            ])
            (bashScript "git-forget-path" "${common}/git-forget-path" [
              git
              git-filter-repo
            ])
            (bashScript "git-rename-github-default-branch" "${common}/git-rename-github-default-branch" [
              gh
              git
              jq
            ])
            (bashScript "git-use-unibe-identity" "${common}/git-use-unibe-identity" [ git ])
            (bashScript "init-ansible-project" "${common}/init-ansible-project" [ ])
            (bashScript "lego_print_storage_labels" "${common}/lego_print_storage_labels" [
              curl
              jq
            ])
            (bashScript "lego_set_infos" "${common}/lego_set_infos" [
              curl
              jq
            ])
            (bashScript "lego_set_search" "${common}/lego_set_search" (
              [
                curl
                jq
              ]
              ++ column
            ))
            (bashScript "media-concatenate" "${common}/media-concatenate" [ ffmpeg-headless ])
            (bashScript "playtube" "${common}/playtube" [ ])
            (bashScript "renumber-files" "${common}/renumber-files" [ coreutils ])
            (bashScript "trim-video" "${common}/trim-video" [
              ffmpeg-headless
              gawk
            ])
            (bashScript "video-convert-to-hevc" "${common}/video-convert-to-hevc" [ ffmpeg-headless ])
          ]);

        home.file = {
          "${config.xdg.binHome}/colors-tmux" = {
            source = "${common}/colors-tmux";
            executable = true;
          };
          "${config.xdg.binHome}/rename-files" = {
            source = "${common}/rename-files";
            executable = true;
          };
          "${config.xdg.binHome}/termtester" = {
            source = "${common}/termtester";
            executable = true;
          };
        };
      }

      (lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
        home.packages = with pkgs; [
          rsync
          music
          # No `nix` here: the system's Determinate Nix CLI must stay first on
          # PATH. darwin-rebuild and sudo also come from the system.
          (bashScript "darwin-switch-summary" ../../../scripts/darwin-switch-summary.sh [
            coreutils
            jq
          ])
          (bashScript "backup-job-on-gimli" "${darwin}/backup-job-on-gimli" [ rsync ])
          # ssh stays the system one (1Password agent config).
          (bashScript "sync-to-gimli" "${darwin}/sync-to-gimli" [ rsync ])
          (bashScript "tytplay" "${darwin}/tytplay" [
            chafa
            curl
            fzf
            gawk
          ])
        ];

        programs.zsh.siteFunctions._music = builtins.readFile ../apps/zsh/completions/_music;
        programs.zsh.initContent = ''
          compdef _music music
        '';
      })
    ];
}
