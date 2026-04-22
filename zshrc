# ~/.zshrc — Dustin Floer's Claude Code + Terminal setup
# Companion repo: github.com/dustinfloer/claude-code-dotfiles
#
# This file is symlinked from the dotfiles repo. Don't edit directly —
# edit the source in ~/.dotfiles/zshrc and commit. Personal overrides
# go in ~/.zshrc.local (auto-sourced at the bottom, gitignored).

# ────────────────────────────────────────────────────────────────────
# Oh My Zsh
# ────────────────────────────────────────────────────────────────────

export ZSH="$HOME/.oh-my-zsh"

# Starship takes over the prompt — disable OMZ theme
ZSH_THEME=""

# Keep plugins minimal. Adding more slows shell startup.
plugins=(git)

source $ZSH/oh-my-zsh.sh

# ────────────────────────────────────────────────────────────────────
# Node (nvm)
# ────────────────────────────────────────────────────────────────────

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# ────────────────────────────────────────────────────────────────────
# Shopify-internal (tec agent) — safe to remove if you're not at Shopify
# ────────────────────────────────────────────────────────────────────

[[ -x "$HOME/.local/state/tec/profiles/base/current/global/init" ]] && \
  eval "$($HOME/.local/state/tec/profiles/base/current/global/init zsh)"

# ────────────────────────────────────────────────────────────────────
# SE Assistant / MCP helpers — Shopify-specific
# Safe to remove if you're not running the SE Assistant stack.
# ────────────────────────────────────────────────────────────────────

# Quick refresh — kills shopify-mcp-bridge
alias mcp-refresh='pkill -9 -f "shopify-mcp-bridge" && echo "✓ MCP processes killed — fresh auth on next use"'

# Nuclear option — kills ALL MCP-related processes + clears lock files
alias mcp-full='pkill -9 -f "shopify-mcp-bridge|uvx|node.*mcp" && rm -f /tmp/shopify-mcp-bridge-*.lock && echo "✓ Full MCP reset complete"'

# Check what MCP processes are running
alias mcp-status='ps aux | grep -i "[m]cp\|[s]hopify-mcp\|[u]vx.*shopify" | grep -v grep'

# ────────────────────────────────────────────────────────────────────
# Modern terminal stack
# ────────────────────────────────────────────────────────────────────

# Starship prompt — two-line with git state + cmd duration
eval "$(starship init zsh)"

# zoxide — smarter cd. Type `z <partial>` to jump to frecent dirs.
eval "$(zoxide init zsh)"

# fzf shell integration — ctrl+r history, ctrl+t files, alt+c dirs
source <(fzf --zsh)

# eza — modern ls with icons + git status
alias ls='eza --icons --group-directories-first'
alias ll='eza -lh --icons --group-directories-first --git'
alias la='eza -lah --icons --group-directories-first --git'
alias lt='eza --tree --icons --level=2'

# bat — cat with syntax highlighting
# Use plain `cat` in pipes; `bat` for viewing; `catp` for plain-mode bat.
alias catp='bat --plain'

# ────────────────────────────────────────────────────────────────────
# Personal overrides (gitignored)
# Put tokens, machine-specific paths, and experiments here.
# ────────────────────────────────────────────────────────────────────

[[ -f "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"
