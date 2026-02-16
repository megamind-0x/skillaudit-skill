#!/bin/bash
# SkillAudit Pre-Install Gate — quick allow/warn/deny decision
# Usage: bash gate.sh <github-url>

set -e

API="https://skillaudit.vercel.app"
TARGET="$1"

if [ -z "$TARGET" ]; then
  echo "Usage: gate.sh <github-url>"
  exit 1
fi

RESPONSE=$(curl -s "$API/gate?url=$(python3 -c "import urllib.parse; print(urllib.parse.quote('$TARGET'))")")

echo "$RESPONSE" | python3 -m json.tool 2>/dev/null || echo "$RESPONSE"
