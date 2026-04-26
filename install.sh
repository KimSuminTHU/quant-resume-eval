#!/usr/bin/env bash
# Install quant-resume-eval skill + agent into Claude Code config.

set -euo pipefail

CLAUDE_DIR="${CLAUDE_DIR:-$HOME/.claude}"
SKILL_DIR="$CLAUDE_DIR/skills"
AGENT_DIR="$CLAUDE_DIR/agents"

mkdir -p "$SKILL_DIR" "$AGENT_DIR"

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

cp -r "$REPO_DIR/skills/quant-resume-review" "$SKILL_DIR/"
cp "$REPO_DIR/agents/quant-resume-critic.md" "$AGENT_DIR/"

echo "✅ Installed:"
echo "   $SKILL_DIR/quant-resume-review/SKILL.md"
echo "   $AGENT_DIR/quant-resume-critic.md"
echo ""
echo "Restart Claude Code (or open a new session) to pick up the new skill/agent."
echo ""
echo "Usage:"
echo "  > Review my resume at /path/to/resume.tex"
echo "  > Run the quant-resume-critic on /path/to/resume.pdf"
