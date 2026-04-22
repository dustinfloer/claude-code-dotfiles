#!/usr/bin/env bash
# Claude Code + Terminal dotfiles installer.
# Safe to re-run — backs up existing configs before overwriting.
#
# Usage:
#   git clone https://github.com/dustinfloer/claude-code-dotfiles ~/.dotfiles
#   cd ~/.dotfiles && ./install.sh

set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles-backup-$(date +%Y%m%d-%H%M%S)"

echo ""
echo "  ╭─ Claude Code + Terminal dotfiles installer"
echo "  ├─ source:  $DOTFILES_DIR"
echo "  ╰─ backups: $BACKUP_DIR"
echo ""
mkdir -p "$BACKUP_DIR"

# Helper — backup existing file (if present) then symlink.
link() {
  local src="$1"
  local dst="$2"
  if [[ -e "$dst" && ! -L "$dst" ]]; then
    echo "  backup  $dst"
    mv "$dst" "$BACKUP_DIR/$(basename "$dst")"
  elif [[ -L "$dst" ]]; then
    rm "$dst"
  fi
  mkdir -p "$(dirname "$dst")"
  ln -s "$src" "$dst"
  echo "  link    $dst → $(basename "$src")"
}

# ─── 1. Homebrew ───
if ! command -v brew >/dev/null; then
  echo "→ Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

# ─── 2. Tools from Brewfile ───
echo ""
echo "→ Installing tools (brew bundle)..."
brew bundle --file="$DOTFILES_DIR/Brewfile"

# ─── 3. Oh My Zsh ───
if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
  echo ""
  echo "→ Installing Oh My Zsh..."
  RUNZSH=no CHSH=no sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

# ─── 4. Symlink configs ───
echo ""
echo "→ Linking configs..."
link "$DOTFILES_DIR/zshrc"           "$HOME/.zshrc"
link "$DOTFILES_DIR/starship.toml"   "$HOME/.config/starship.toml"
link "$DOTFILES_DIR/ghostty/config"  "$HOME/.config/ghostty/config"

# ─── 5. Configure delta as git pager ───
echo ""
echo "→ Configuring delta..."
git config --global core.pager delta
git config --global interactive.diffFilter "delta --color-only"
git config --global delta.navigate true
git config --global delta.line-numbers true
git config --global merge.conflictstyle diff3
git config --global diff.colorMoved default

# ─── 6. Create .zshrc.local for personal overrides ───
if [[ ! -f "$HOME/.zshrc.local" ]]; then
  cat > "$HOME/.zshrc.local" <<'EOF'
# ~/.zshrc.local — personal overrides, gitignored
# Auto-sourced by ~/.zshrc.
# Put tokens, machine-specific paths, and experiments here.

# Examples:
# export SHOPIFY_TALENT_TOKEN="..."
# export EDITOR=vim
# alias work='cd ~/Documents/SE-Assistant'
EOF
  echo "  created ~/.zshrc.local (personal overrides)"
fi

echo ""
echo "  ✓ Done."
echo ""
echo "  Next steps:"
echo "    1. Open a new terminal, or run: source ~/.zshrc"
echo "    2. Open Ghostty (cmd+space → ghostty)"
echo "    3. Try: lazygit, z <dir>, rg <pattern>, eza --tree"
echo ""
echo "  Your old configs are in: $BACKUP_DIR"
echo "  To revert: mv $BACKUP_DIR/* ~/"
echo ""
