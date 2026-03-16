# dotfiles

Kayla's machine setup. Run `install.sh` on a fresh Mac and you're good to go.

## What's included

| File/Folder | What it does |
|-------------|-------------|
| `install.sh` | Installs everything — run this first |
| `zprofile` | Homebrew path setup (Apple Silicon) |
| `zshrc` | Shell config, aliases, shortcuts |
| `claude/CLAUDE.md` | Global Claude Code behavior instructions |
| `claude/AgentPack.md` | Multi-agent review framework (10 specialists) |
| `claude/settings.json` | Claude Code settings |
| `claude/statusline.sh` | Context window usage in status bar |
| `claude/skills/` | Custom slash commands for Claude Code |

## Fresh machine setup

```bash
# 1. Install Homebrew manually if needed
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# 2. Clone this repo
git clone https://github.com/kayla-droid/dotfiles.git ~/projects/dotfiles

# 3. Run the installer
cd ~/projects/dotfiles && bash install.sh
```

## What gets installed

- **Homebrew** — package manager
- **gh** — GitHub CLI
- **jq** — JSON processor (used by Claude statusline)
- Shell config (`.zprofile`, `.zshrc`)
- Claude Code config + skills

## Updating

When you change a config file on your machine, copy it back here and commit:

```bash
cp ~/.zshrc ~/projects/dotfiles/zshrc
cp ~/.claude/CLAUDE.md ~/projects/dotfiles/claude/CLAUDE.md
# etc.
cd ~/projects/dotfiles && git add -A && git commit -m "chore: update config"
git push
```
