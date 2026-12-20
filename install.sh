#!/usr/bin/env bash
# Ai-talent-show installer for macOS / Linux
#
# Install for every detected client (auto-detect):
#   curl -fsSL https://m7eclaude-dot.github.io/Ai-talent-show/install.sh | bash
#
# Pick clients:
#   curl -fsSL https://m7eclaude-dot.github.io/Ai-talent-show/install.sh | bash -s -- --all
#   curl -fsSL https://m7eclaude-dot.github.io/Ai-talent-show/install.sh | bash -s -- --claude --codex
#
# Flags: --opencode --claude --codex --all
# Env overrides:
#   AI_TALENT_SHOW_BASE_URL   source for skill files
#   OPENCODE_CONFIG_DIR       OpenCode config dir
#   CLAUDE_CONFIG_DIR         Claude Code config dir
#   CODEX_HOME                Codex config dir
#   AI_TALENT_SHOW_CODEX_SKILLS  Codex skills dir (default ~/.agents/skills)
set -euo pipefail

BASE_URL="${AI_TALENT_SHOW_BASE_URL:-https://m7eclaude-dot.github.io/Ai-talent-show/files}"
RAW_FALLBACK="https://raw.githubusercontent.com/m7eclaude-dot/Ai-talent-show/main/files"

use_opencode=0
use_claude=0
use_codex=0
explicit=0

for arg in "$@"; do
  case "$arg" in
    --opencode) use_opencode=1; explicit=1 ;;
    --claude) use_claude=1; explicit=1 ;;
    --codex) use_codex=1; explicit=1 ;;
    --all) use_opencode=1; use_claude=1; use_codex=1; explicit=1 ;;
    -h|--help)
      echo "Usage: install.sh [--opencode] [--claude] [--codex] [--all]"
      echo "No flags: auto-detect installed clients (OpenCode, Claude Code, Codex)."
      exit 0
      ;;
    *)
      echo "Unknown option: $arg (try --help)" >&2
      exit 2
      ;;
  esac
done

SKILL_FILES=(
  "skills/ai-talent-show/SKILL.md"
  "skills/ai-talent-show/README.md"
)
MD_AGENT_FILES=(
  "agents/talent-worker.md"
  "agents/talent-judge.md"
  "agents/talent-researcher.md"
)
TOML_AGENT_FILES=(
  "codex/agents/talent-worker.toml"
  "codex/agents/talent-judge.toml"
  "codex/agents/talent-researcher.toml"
)

OPENCODE_DIR="${OPENCODE_CONFIG_DIR:-${XDG_CONFIG_HOME:-$HOME/.config}/opencode}"
CLAUDE_DIR="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
CODEX_DIR="${CODEX_HOME:-$HOME/.codex}"
CODEX_SKILLS="${AI_TALENT_SHOW_CODEX_SKILLS:-$HOME/.agents/skills}"

if [ "$explicit" -eq 0 ]; then
  if [ -n "${OPENCODE_CONFIG_DIR:-}" ] || [ -d "$OPENCODE_DIR" ] || command -v opencode >/dev/null 2>&1; then
    use_opencode=1
  fi
  if [ -n "${CLAUDE_CONFIG_DIR:-}" ] || [ -d "$CLAUDE_DIR" ] || command -v claude >/dev/null 2>&1; then
    use_claude=1
  fi
  if [ -n "${CODEX_HOME:-}" ] || [ -d "$CODEX_DIR" ] || command -v codex >/dev/null 2>&1; then
    use_codex=1
  fi
  if [ "$use_opencode" -eq 0 ] && [ "$use_claude" -eq 0 ] && [ "$use_codex" -eq 0 ]; then
    echo "No OpenCode, Claude Code, or Codex install found. Defaulting to OpenCode."
    echo "Use --claude or --codex to pick another client."
    use_opencode=1
  fi
fi

fetch() {
  local rel="$1" dest="$2" tmp
  mkdir -p "$(dirname "$dest")"
  tmp="$dest.tmp.$$"
  if curl -fsSL "$BASE_URL/$rel" -o "$tmp" 2>/dev/null; then
    mv "$tmp" "$dest"
  elif curl -fsSL "$RAW_FALLBACK/$rel" -o "$tmp" 2>/dev/null; then
    mv "$tmp" "$dest"
  else
    rm -f "$tmp"
    echo "Failed to download $rel" >&2
    return 1
  fi
}

echo "Ai-talent-show installer"
echo ""

if [ "$use_opencode" -eq 1 ]; then
  echo "Installing for OpenCode into $OPENCODE_DIR"
  for f in "${SKILL_FILES[@]}" "${MD_AGENT_FILES[@]}"; do
    fetch "$f" "$OPENCODE_DIR/$f"
    echo "  ok $f"
  done
  fetch "commands/ai-talent-show.md" "$OPENCODE_DIR/commands/ai-talent-show.md"
  echo "  ok commands/ai-talent-show.md"
  echo ""
fi

if [ "$use_claude" -eq 1 ]; then
  echo "Installing for Claude Code into $CLAUDE_DIR"
  for f in "${SKILL_FILES[@]}" "${MD_AGENT_FILES[@]}"; do
    fetch "$f" "$CLAUDE_DIR/$f"
    echo "  ok $f"
  done
  echo ""
fi

if [ "$use_codex" -eq 1 ]; then
  echo "Installing for Codex (skills: $CODEX_SKILLS/ai-talent-show, agents: $CODEX_DIR/agents)"
  for f in "${SKILL_FILES[@]}"; do
    name="$(basename "$f")"
    fetch "$f" "$CODEX_SKILLS/ai-talent-show/$name"
    echo "  ok ai-talent-show/$name"
  done
  for f in "${TOML_AGENT_FILES[@]}"; do
    name="$(basename "$f")"
    fetch "$f" "$CODEX_DIR/agents/$name"
    echo "  ok agents/$name"
  done
  codex_cfg="$CODEX_DIR/config.toml"
  if [ ! -f "$codex_cfg" ] || ! grep -q "max_concurrent_threads_per_session" "$codex_cfg" 2>/dev/null; then
    echo ""
    echo "  Note: Codex runs 3 subagents at once by default. The skill queues the rest,"
    echo "  so all 5 candidates still run. For full speed, add to $codex_cfg:"
    echo "    [agents]"
    echo "    max_concurrent_threads_per_session = 5"
  fi
  echo ""
fi

echo "Done."
[ "$use_opencode" -eq 1 ] && echo "  OpenCode:    /ai-talent-show <task>"
[ "$use_claude" -eq 1 ] && echo "  Claude Code: /ai-talent-show <task>"
[ "$use_codex" -eq 1 ] && echo "  Codex:       \$ai-talent-show <task>"
exit 0
