#!/usr/bin/env bash
# install.sh — One-line installer for claude-code-statusline
#
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/kcchien/claude-code-statusline/main/install.sh | bash
#   — or —
#   git clone https://github.com/kcchien/claude-code-statusline.git && cd claude-code-statusline && ./install.sh

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
TARGET="$CONFIG_DIR/statusline.sh"
SETTINGS="$CONFIG_DIR/settings.json"

echo "◆ claude-code-statusline installer"
echo ""

# Check dependencies
if ! command -v jq &>/dev/null; then
  echo "⚠ jq is required but not installed."
  echo "  Install: brew install jq (macOS) or apt install jq (Linux)"
  exit 1
fi

# Copy script
if [[ -f "$SCRIPT_DIR/statusline.sh" ]]; then
  cp "$SCRIPT_DIR/statusline.sh" "$TARGET"
else
  echo "Downloading statusline.sh..."
  curl -fsSL "https://raw.githubusercontent.com/kcchien/claude-code-statusline/main/statusline.sh" -o "$TARGET"
fi
chmod +x "$TARGET"
echo "✓ Installed to $TARGET"

# Update settings.json
if [[ -f "$SETTINGS" ]]; then
  if grep -q '"statusLine"' "$SETTINGS" 2>/dev/null; then
    echo ""
    echo "⚠ Your settings.json already has a statusLine config."
    echo "  To use this script, update it to:"
    echo ""
    echo '  "statusLine": {'
    echo '    "type": "command",'
    echo "    \"command\": \"$TARGET\","
    echo '    "timeout": 10'
    echo '  }'
    echo ""
  else
    echo ""
    echo "Add this to your $SETTINGS:"
    echo ""
    echo '  "statusLine": {'
    echo '    "type": "command",'
    echo "    \"command\": \"$TARGET\","
    echo '    "timeout": 10'
    echo '  }'
    echo ""
  fi
else
  echo ""
  echo "No settings.json found. Create $SETTINGS with:"
  echo ""
  echo '{'
  echo '  "statusLine": {'
  echo '    "type": "command",'
  echo "    \"command\": \"$TARGET\","
  echo '    "timeout": 10'
  echo '  }'
  echo '}'
  echo ""
fi

echo "✓ Done! Restart Claude Code to see the status line."
