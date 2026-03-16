#!/usr/bin/env bash
set -e

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Starting dotfiles install..."

# ── Homebrew ──────────────────────────────────────────────────────────────────
if ! command -v brew &>/dev/null; then
  if [ -f /opt/homebrew/bin/brew ]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  else
    echo "Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    eval "$(/opt/homebrew/bin/brew shellenv)"
  fi
fi

echo "Homebrew: ok"

# ── Homebrew packages ─────────────────────────────────────────────────────────
brew install gh jq

echo "Packages: ok"

# ── Shell config ──────────────────────────────────────────────────────────────
cp "$DOTFILES/zprofile" ~/.zprofile
cp "$DOTFILES/zshrc" ~/.zshrc

echo "Shell config: ok"

# ── Claude Code config ────────────────────────────────────────────────────────
mkdir -p ~/.claude/skills

cp "$DOTFILES/claude/CLAUDE.md" ~/.claude/CLAUDE.md
cp "$DOTFILES/claude/AgentPack.md" ~/.claude/AgentPack.md
cp "$DOTFILES/claude/settings.json" ~/.claude/settings.json
cp "$DOTFILES/claude/statusline.sh" ~/.claude/statusline.sh
chmod +x ~/.claude/statusline.sh
cp "$DOTFILES/claude/skills/"*.md ~/.claude/skills/

echo "Claude config: ok"

# ── GitHub auth ───────────────────────────────────────────────────────────────
if ! gh auth status &>/dev/null; then
  echo ""
  echo "Log in to GitHub:"
  gh auth login
else
  echo "GitHub: already logged in"
fi

echo ""
echo "Done. Open a new terminal to apply shell changes."
