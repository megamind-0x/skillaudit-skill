#!/bin/bash
# SkillAudit Scanner — calls the free SkillAudit API
# Usage: bash scan.sh <github-url-or-local-path> [--deep]

set -e

API="https://skillaudit.vercel.app"
TARGET="$1"
DEEP=""

if [ -z "$TARGET" ]; then
  echo "Usage: scan.sh <github-url-or-local-path> [--deep]"
  exit 1
fi

if [ "$2" = "--deep" ]; then
  DEEP="true"
fi

# If it's a local path, scan locally via npx
if [ -d "$TARGET" ] || [ -f "$TARGET" ]; then
  if command -v npx &>/dev/null; then
    if [ "$DEEP" = "true" ]; then
      npx skillaudit "$TARGET" --deep
    else
      npx skillaudit "$TARGET"
    fi
  else
    echo "Error: npx not found. Install Node.js to scan local paths, or provide a GitHub URL."
    exit 1
  fi
  exit 0
fi

# Remote URL — use the API
if [ "$DEEP" = "true" ]; then
  ENDPOINT="$API/scan/deep"
else
  ENDPOINT="$API/scan/url"
fi

RESPONSE=$(curl -s -X POST "$ENDPOINT" \
  -H "Content-Type: application/json" \
  -d "{\"url\": \"$TARGET\"}")

echo "$RESPONSE" | python3 -m json.tool 2>/dev/null || echo "$RESPONSE"
