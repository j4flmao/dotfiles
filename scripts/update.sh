#!/usr/bin/env bash
set -euo pipefail

GREEN='\033[0;32m'; YELLOW='\033[1;33m'; RED='\033[0;31m'; NC='\033[0m'
info()    { echo -e "${GREEN}[dotfiles]${NC} $*"; }
warn()    { echo -e "${YELLOW}[warn]${NC} $*"; }
error()   { echo -e "${RED}[error]${NC} $*"; exit 1; }

DOTFILES_DIR="$(cd "$(dirname "$0")/.." && pwd)"
source "$DOTFILES_DIR/scripts/detect.sh"

info "=== Updating dotfiles ==="

cd "$DOTFILES_DIR"
if [ -d .git ]; then
  git pull --rebase origin main
else
  warn "Not a git repository — skipping dotfiles pull"
fi

case "$OS" in
  linux)
    sudo apt update -qq && sudo apt upgrade -y
    ;;
  macos)
    brew update && brew upgrade
    ;;
esac

info "Updating zsh plugins..."
zsh -i -c "zinit update --all" 2>/dev/null || true

info "Updating nvim plugins..."
nvim --headless "+Lazy! sync" +qa 2>/dev/null || true

info "Updating tmux plugins..."
~/.tmux/plugins/tpm/bin/update_plugins all 2>/dev/null || true

info "Updating mason tools..."
nvim --headless "+MasonUpdate" +qa 2>/dev/null || true

info "All updated!"
