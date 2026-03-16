export PATH="$HOME/.local/bin:$PATH"

# ── Aliases ───────────────────────────────────────────────────────────────────
alias ll="ls -lah"
alias gs="git status"
alias gp="git push"
alias gl="git log --oneline -10"
alias projects="cd ~/projects"

# ── Git shortcuts ─────────────────────────────────────────────────────────────
function gc() { git commit -m "$*"; }
function gac() { git add -A && git commit -m "$*"; }

# ── Dev tools ─────────────────────────────────────────────────────────────────
export EDITOR="code"
