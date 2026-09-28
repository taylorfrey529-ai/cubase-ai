#!/usr/bin/env bash
set -euo pipefail
CFG=/mnt/data/ubuntu-desktop-workspace/config/Cubase-AI/network.env
[[ $# -eq 1 ]] || { echo "usage: $0 URL | --clear" >&2; exit 64; }
if [[ "$1" == "--clear" ]]; then proxy=''; mode='direct-allowlist'; else proxy="$1"; mode='proxy'; fi
umask 077
printf 'CUBASE_NETWORK_MODE=%s\nCUBASE_HTTP_PROXY=%s\nCUBASE_HTTPS_PROXY=%s\nCUBASE_ALL_PROXY=%s\n' "$mode" "$proxy" "$proxy" "$proxy" > "$CFG"
chmod 0600 "$CFG"
