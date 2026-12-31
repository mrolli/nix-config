#!/usr/bin/env bash
set -euo pipefail

host=""
flake_dir="${NIX_SYSTEM_FLAKE_DIR:-$HOME/.nix-config}"

usage() {
  cat <<'EOF'
Usage: darwin-switch-summary [--host <name>]

Builds the Darwin system output, prints a summary of what changes compared to the
currently running system, shows an applications version-change table, and asks
whether to switch. Without --host, selects the Den configuration named in
/run/current-system/darwin-host (written by the configuration itself).

A --host other than the local one is switched remotely: the SSH target is the
host's roster name (an SSH alias), the new closure is copied there with
`nix copy`, compared against the remote system, and activated over `ssh -t`.
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
  --host)
    if [[ $# -lt 2 || -z "$2" ]]; then
      usage >&2
      exit 1
    fi
    host="$2"
    shift 2
    ;;
  -h | --help)
    usage
    exit 0
    ;;
  *)
    echo "Unknown option: $1" >&2
    usage >&2
    exit 1
    ;;
  esac
done

require_commands() {
  local cmd
  for cmd in "$@"; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
      echo "Missing required command: $cmd" >&2
      exit 1
    fi
  done
}

resolve_current_system() {
  local candidate
  for candidate in /run/current-system /nix/var/nix/profiles/system; do
    if [[ -e "$candidate" ]]; then
      realpath "$candidate"
      return 0
    fi
  done
  return 1
}

# nix_path_info_json <store-path> <output-file> [nix store options...]
nix_path_info_json() {
  local target_path="$1" out="$2"
  shift 2
  if nix path-info "$@" --recursive --json --json-format 2 "$target_path" >"$out" 2>/dev/null; then
    return 0
  fi
  nix path-info "$@" --recursive --json "$target_path" >"$out"
}

cd "$flake_dir"

# Written by den-defaults.nix; avoids evaluating (and copying) the flake.
local_host=""
if [[ -r /run/current-system/darwin-host ]]; then
  local_host="$(</run/current-system/darwin-host)"
fi
if [[ -z "$host" ]]; then
  host="$local_host"
  if [[ -z "$host" ]]; then
    echo "Could not read /run/current-system/darwin-host; use --host <name>." >&2
    exit 1
  fi
fi

# Remote unless the host is the local one. Without a local darwin-host (first
# switch on a fresh host) an explicit --host is local.
remote=false
if [[ -n "$local_host" && "$host" != "$local_host" ]]; then
  remote=true
fi

require_commands nix jq
if [[ "$remote" == true ]]; then
  require_commands ssh
else
  require_commands darwin-rebuild sudo
fi

attr="darwinConfigurations.${host}.system"
tmp_dir="$(mktemp -d)"
ssh_opts=()
cleanup() {
  if [[ "$remote" == true ]]; then
    ssh ${ssh_opts[@]+"${ssh_opts[@]}"} -O exit "$host" >/dev/null 2>&1 || true
  fi
  rm -rf "$tmp_dir"
}
trap cleanup EXIT

store_opts=()
if [[ "$remote" == true ]]; then
  # One SSH connection (and one authentication) for every step, nix included.
  ssh_opts=(-o ControlMaster=auto -o "ControlPath=${tmp_dir}/ssh-%C" -o ControlPersist=120)
  export NIX_SSHOPTS="${ssh_opts[*]}"
  store_opts=(--store "ssh-ng://${host}")
  echo "Remote host: ${host} (via ssh ${host})"
fi

echo "Building ${attr} ..."
new_system_path="$(nix build --no-link --print-out-paths ".#${attr}")"

if [[ "$remote" == true ]]; then
  # Prints "<darwin-host>|<current system>"; both empty on a host that was
  # never activated.
  # shellcheck disable=SC2016 # expanded on the remote host.
  remote_state="$(ssh -n "${ssh_opts[@]}" "$host" '
    name=""; sys=""
    [ -r /run/current-system/darwin-host ] && name="$(cat /run/current-system/darwin-host)"
    for p in /run/current-system /nix/var/nix/profiles/system; do
      if [ -e "$p" ]; then sys="$(realpath "$p")"; break; fi
    done
    printf "%s|%s" "$name" "$sys"
  ')"
  remote_name="${remote_state%%|*}"
  current_system_path="${remote_state#*|}"

  if [[ -n "$current_system_path" && "$remote_name" != "$host" ]]; then
    echo "ssh ${host} runs darwin-host '${remote_name:-<none>}', not '${host}'; check the SSH alias." >&2
    exit 1
  fi

  echo "Copying closure to ${host} ..."
  nix copy --no-check-sigs --to "ssh-ng://${host}" "$new_system_path" </dev/null
elif ! current_system_path="$(resolve_current_system)"; then
  echo "Could not resolve current system profile path." >&2
  exit 1
fi

echo "Current system: ${current_system_path:-<none, first activation>}"
echo "New system:     ${new_system_path}"
echo

if [[ -n "$current_system_path" ]]; then
  nix_path_info_json "$current_system_path" "$tmp_dir/current-closure.json" ${store_opts[@]+"${store_opts[@]}"}
else
  echo "[]" >"$tmp_dir/current-closure.json"
fi
nix_path_info_json "$new_system_path" "$tmp_dir/new-closure.json" ${store_opts[@]+"${store_opts[@]}"}

# jq helper shared by both reports: the closure entries as a list of path
# infos, whichever `nix path-info --json` format produced them.
# shellcheck disable=SC2016 # jq code; $ is jq syntax, not shell.
jq_closure_entries='
  def closureEntries($doc):
    if ($doc | type) == "array" then
      $doc
    elif ($doc | type) == "object" and (($doc.info // null) | type) == "object" then
      $doc.info
      | to_entries
      | map(
          . as $entry
          | $entry.value
          | if (.path // null) == null then
              . + { path: (($entry.value.storeDir // "/nix/store") + "/" + $entry.key) }
            else
              .
            end
        )
    elif ($doc | type) == "object" then
      if (($doc.path // null) | type) == "string" then
        [$doc]
      else
        $doc
        | to_entries
        | map(select(.value | type == "object"))
        | map(.value + { path: (.value.path // .key) })
      end
    else
      []
    end;
'

echo "### System change summary"
jq -n \
  --slurpfile current "$tmp_dir/current-closure.json" \
  --slurpfile next "$tmp_dir/new-closure.json" \
  "$jq_closure_entries"'
  def toMap($arr):
    reduce ($arr[] | select((.path // null) != null)) as $item ({}; .[$item.path] = $item);

  (closureEntries($current[0])) as $cur
  | (closureEntries($next[0])) as $nxt
  | (toMap($cur)) as $curMap
  | (toMap($nxt)) as $nxtMap
  | ($curMap | keys_unsorted) as $curPaths
  | ($nxtMap | keys_unsorted) as $nxtPaths
  | ($nxtPaths - $curPaths) as $added
  | ($curPaths - $nxtPaths) as $removed
  | {
      current_paths: ($curPaths | length),
      next_paths: ($nxtPaths | length),
      added_paths: ($added | length),
      removed_paths: ($removed | length),
      current_closure_size: (($cur | map(.narSize // 0) | add) // 0),
      next_closure_size: (($nxt | map(.narSize // 0) | add) // 0)
    }
  | .closure_size_delta = (.next_closure_size - .current_closure_size)
  ' >"$tmp_dir/summary.json"

jq -r '
  [
    "Current closure paths: \(.current_paths)",
    "New closure paths:     \(.next_paths)",
    "Added paths:           \(.added_paths)",
    "Removed paths:         \(.removed_paths)",
    "Current closure size:  \(.current_closure_size) bytes",
    "New closure size:      \(.next_closure_size) bytes",
    "Closure size delta:    \(.closure_size_delta) bytes"
  ] | .[]
' "$tmp_dir/summary.json"

jq -n \
  --slurpfile current "$tmp_dir/current-closure.json" \
  --slurpfile next "$tmp_dir/new-closure.json" \
  "$jq_closure_entries"'
  def normalize($path):
    ($path | split("/") | last | sub("^[a-z0-9]{32}-"; "")) as $drvName
    | (
        # Lazy name: like Nix parseDrvName, the version starts at the first
        # "-" followed by a digit (keeps e.g. "0-unstable-2026-11-20" whole).
        if ($drvName | test("^(?<name>.+?)-(?<version>[0-9][A-Za-z0-9.+:_~-]*)$")) then
          ($drvName | capture("^(?<name>.+?)-(?<version>[0-9][A-Za-z0-9.+:_~-]*)$"))
        else
          { name: $drvName, version: null }
        end
      );

  # A name can occur in several versions, and each output of a package
  # (curl-8.23.0, curl-8.23.0-bin, curl-8.23.0-man) parses as its own
  # version. Strip common output suffixes and compare the version sets.
  def toVersionMap($arr):
    reduce $arr[] as $item ({};
      (normalize($item.path)) as $n
      | if $n.version == null then .
        else .[$n.name] += [$n.version | sub("-(bin|dev|devdoc|doc|info|lib|man|out|static|tex|texdoc|tlpkg)$"; "")]
        end
    )
    | map_values(unique | join(", "));

  (toVersionMap(closureEntries($current[0]))) as $cur
  | (toVersionMap(closureEntries($next[0]))) as $nxt
  | (($cur | keys_unsorted) + ($nxt | keys_unsorted) | unique) as $all
  | [
      $all[] as $name
      | ($cur[$name] // null) as $before
      | ($nxt[$name] // null) as $after
      | select($before != $after)
      | {
          app: $name,
          before: $before,
          after: $after,
          change: (
            if $before == null then "added"
            elif $after == null then "removed"
            else "updated"
            end
          )
        }
    ]
  | sort_by(.app)
  ' >"$tmp_dir/app-changes.json"

echo
echo "### Application version changes"

if [[ "$(jq 'length' "$tmp_dir/app-changes.json")" -eq 0 ]]; then
  echo "No application/package version changes detected."
else
  jq -r '
    ["| App | Previous | New | Change |", "|---|---|---|---|"]
    + (map("| \(.app) | \(.before // "-") | \(.after // "-") | \(.change) |"))
    | .[]
  ' "$tmp_dir/app-changes.json"
fi

echo
read -r -p "Switch to the new configuration now? [y/N] " answer
if [[ "$answer" =~ ^[Yy]([Ee][Ss])?$ ]]; then
  if [[ "$remote" == true ]]; then
    # Same steps as darwin-rebuild switch: set the system profile, activate.
    printf -v remote_cmd 'sudo %q -p /nix/var/nix/profiles/system --set %q && sudo %q' \
      /nix/var/nix/profiles/default/bin/nix-env "$new_system_path" "${new_system_path}/activate"
    ssh "${ssh_opts[@]}" -t "$host" "$remote_cmd"
  else
    sudo darwin-rebuild switch --flake ".#${host}"
  fi
else
  echo "Skipped switch."
fi
