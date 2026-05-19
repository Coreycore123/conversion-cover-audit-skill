#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage:
  ./install.sh codex
  ./install.sh claude
  ./install.sh openclaw
  ./install.sh workbuddy
  ./install.sh agents

Targets:
  codex      Install to ~/.codex/skills/conversion-cover-audit
  claude     Install to ~/.claude/skills/conversion-cover-audit
  openclaw   Install to ~/.openclaw/skills/conversion-cover-audit
  workbuddy  Install to ~/.workbuddy/skills/conversion-cover-audit
  agents     Install to ~/.agents/skills/conversion-cover-audit
EOF
}

if [ "${1:-}" = "" ]; then
  usage
  exit 1
fi

case "$1" in
  codex)
    target="$HOME/.codex/skills/conversion-cover-audit"
    ;;
  claude|claudecode|claude-code)
    target="$HOME/.claude/skills/conversion-cover-audit"
    ;;
  openclaw)
    target="$HOME/.openclaw/skills/conversion-cover-audit"
    ;;
  workbuddy)
    target="$HOME/.workbuddy/skills/conversion-cover-audit"
    ;;
  agents)
    target="$HOME/.agents/skills/conversion-cover-audit"
    ;;
  *)
    usage
    exit 1
    ;;
esac

source_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/conversion-cover-audit"

if [ ! -f "$source_dir/SKILL.md" ]; then
  echo "Cannot find skill source at $source_dir" >&2
  exit 1
fi

mkdir -p "$(dirname "$target")"
rm -rf "$target"
cp -R "$source_dir" "$target"

echo "Installed conversion-cover-audit to $target"
