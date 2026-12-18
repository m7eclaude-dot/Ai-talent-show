#!/usr/bin/env bash
# Arena (OpenCode Talent Show) installer for macOS / Linux
# Usage: curl -fsSL https://m7eclaude-dot.github.io/opencode-talent-show/install.sh | bash
set -euo pipefail

BASE_URL="${ARENA_BASE_URL:-https://m7eclaude-dot.github.io/opencode-talent-show/files}"
RAW_FALLBACK="https://raw.githubusercontent.com/m7eclaude-dot/opencode-talent-show/main/files"

if [ -n "${OPENCODE_CONFIG_DIR:-}" ]; then
  CONFIG_DIR="$OPENCODE_CONFIG_DIR"
elif [ -n "${XDG_CONFIG_HOME:-}" ]; then
  CONFIG_DIR="$XDG_CONFIG_HOME/opencode"
else
  CONFIG_DIR="$HOME/.config/opencode"
fi

FILES=(
  "skills/arena/SKILL.md"
  "skills/arena/README.md"
  "commands/arena.md"
  "agents/arena-worker.md"
  "agents/arena-judge.md"
  "agents/arena-researcher.md"
)

fetch() {
  local rel="$1" dest="$2"
  mkdir -p "$(dirname "$dest")"
  if ! curl -fsSL "$BASE_URL/$rel" -o "$dest" 2>/dev/null; then
    curl -fsSL "$RAW_FALLBACK/$rel" -o "$dest"
  fi
}

echo "Installing Arena into $CONFIG_DIR"
for f in "${FILES[@]}"; do
  fetch "$f" "$CONFIG_DIR/$f"
  echo "  ok $f"
done

# Install GitHub CLI when missing
if ! command -v gh >/dev/null 2>&1; then
  echo "Installing GitHub CLI (gh)..."
  if command -v brew >/dev/null 2>&1; then
    brew install gh
  elif command -v apt-get >/dev/null 2>&1; then
    sudo apt-get update -qq && sudo apt-get install -y gh
  elif command -v dnf >/dev/null 2>&1; then
    sudo dnf install -y gh
  else
    OS="$(uname -s | tr '[:upper:]' '[:lower:]')"
    ARCH="$(uname -m)"
    case "$ARCH" in
      x86_64|amd64) ARCH="amd64" ;;
      aarch64|arm64) ARCH="arm64" ;;
    esac
    if [ "$OS" = "linux" ]; then
      URL="$(curl -fsSL https://api.github.com/repos/cli/cli/releases/latest \
        | grep -o "https://[^\"]*linux_${ARCH}\.tar\.gz" | head -n1 || true)"
      if [ -n "$URL" ]; then
        TMP="$(mktemp -d)"
        curl -fsSL "$URL" -o "$TMP/gh.tar.gz"
        tar -xzf "$TMP/gh.tar.gz" -C "$TMP"
        mkdir -p "$HOME/.local/bin"
        cp "$TMP"/gh_*/bin/gh "$HOME/.local/bin/gh"
        chmod +x "$HOME/.local/bin/gh"
        export PATH="$HOME/.local/bin:$PATH"
        rm -rf "$TMP"
      fi
    fi
    command -v gh >/dev/null 2>&1 || echo "Could not auto-install gh. See https://cli.github.com/"
  fi
fi

if command -v gh >/dev/null 2>&1; then
  if gh auth status >/dev/null 2>&1; then
    echo "GitHub CLI ready and logged in."
  else
    echo "GitHub CLI ready. Run 'gh auth login' when you need GitHub access."
  fi
fi

echo ""
echo "Done. Use: /arena <task>"
