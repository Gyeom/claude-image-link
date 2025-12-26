#!/bin/bash
#
# Claude Image Link - Installer
# Makes pasted images clickable in Claude Code
#

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="$HOME/.claude"
HOOKS_DIR="$CLAUDE_DIR/hooks"
SETTINGS_FILE="$CLAUDE_DIR/settings.json"

echo "Installing Claude Image Link..."

# Create directories
mkdir -p "$HOOKS_DIR"

# Copy hook
cp "$SCRIPT_DIR/hooks/userpromptsubmit.py" "$HOOKS_DIR/"
chmod +x "$HOOKS_DIR/userpromptsubmit.py"

echo "Hook installed to: $HOOKS_DIR/userpromptsubmit.py"

# Check if settings.json exists
if [ ! -f "$SETTINGS_FILE" ]; then
    echo "{}" > "$SETTINGS_FILE"
fi

# Check if hook is already configured
if grep -q "userpromptsubmit.py" "$SETTINGS_FILE" 2>/dev/null; then
    echo "Hook already configured in settings.json"
else
    echo ""
    echo "Add this to your ~/.claude/settings.json:"
    echo ""
    cat << 'EOF'
{
  "hooks": {
    "UserPromptSubmit": [
      {
        "matcher": "",
        "hooks": [
          {
            "type": "command",
            "command": "python3 ~/.claude/hooks/userpromptsubmit.py"
          }
        ]
      }
    ]
  }
}
EOF
    echo ""
fi

echo ""
echo "Installation complete!"
echo ""
echo "Usage:"
echo "  1. Paste an image into Claude Code"
echo "  2. Claude will show: Uploaded image: /tmp/claude_img_xxx.png"
echo "  3. Cmd+click the path to open in Preview"
echo ""
