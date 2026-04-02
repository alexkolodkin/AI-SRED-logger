#!/bin/bash
# AI-SRED-logger installer
# Appends SR&ED logging instructions to your Claude Code user-level CLAUDE.md

set -e

CLAUDE_DIR="$HOME/.claude"
CLAUDE_MD="$CLAUDE_DIR/CLAUDE.md"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SOURCE="$SCRIPT_DIR/CLAUDE.md"

# Ensure ~/.claude directory exists
mkdir -p "$CLAUDE_DIR"

# Check if SR&ED instructions already exist
if [ -f "$CLAUDE_MD" ] && grep -q "SR&ED Documentation" "$CLAUDE_MD" 2>/dev/null; then
    echo "SR&ED logging instructions already present in $CLAUDE_MD"
    echo "To reinstall, remove the existing SR&ED section first."
    exit 0
fi

# Append to existing CLAUDE.md or create new one
if [ -f "$CLAUDE_MD" ]; then
    echo "" >> "$CLAUDE_MD"
    echo "---" >> "$CLAUDE_MD"
    echo "" >> "$CLAUDE_MD"
    cat "$SOURCE" >> "$CLAUDE_MD"
    echo "SR&ED logging instructions appended to $CLAUDE_MD"
else
    cp "$SOURCE" "$CLAUDE_MD"
    echo "SR&ED logging instructions installed to $CLAUDE_MD"
fi

echo ""
echo "Done! Start a new Claude Code session in any project."
echo "Claude will automatically create and maintain sred-log.md."
