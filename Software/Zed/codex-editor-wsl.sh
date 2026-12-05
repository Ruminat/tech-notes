#!/usr/bin/env bash
set -euo pipefail

draft="${1:?Expected a Codex draft path}"
local_app_data="${ZED_WINDOWS_LOCALAPPDATA:?Set ZED_WINDOWS_LOCALAPPDATA to Windows LocalAppData on /mnt/c}"
zed="$local_app_data/Programs/Zed/bin/Zed.exe"

temp_dir=$(mktemp -d "$local_app_data/Temp/codex-zed.XXXXXXXX")
windows_draft="$temp_dir/Codex-prompt.md"
trap 'rm -f -- "$windows_draft"; rmdir -- "$temp_dir"' EXIT

cp -- "$draft" "$windows_draft"
"$zed" --existing --wait "$(wslpath -w "$windows_draft")"
cat -- "$windows_draft" > "$draft"
