#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export DOTFILES_DIR

GREEN='\033[0;32m'; YELLOW='\033[1;33m'; RED='\033[0;31m'; NC='\033[0m'
info()    { echo -e "${GREEN}[dotfiles]${NC} $*"; }
warn()    { echo -e "${YELLOW}[warn]${NC} $*"; }
error()   { echo -e "${RED}[error]${NC} $*"; exit 1; }

CI_MODE=false
VERBOSE=false

for arg in "$@"; do
  case $arg in
    --ci)      CI_MODE=true ;;
    --verbose) VERBOSE=true ;;
    --help)
      echo "Usage: ./install.sh [--ci] [--verbose]"
      exit 0 ;;
  esac
done

source "$DOTFILES_DIR/scripts/detect.sh"

info "Detected OS: $OS, Arch: $ARCH, Distro: $DISTRO"
info "Starting dotfiles installation..."

source "$DOTFILES_DIR/scripts/bootstrap.sh"
source "$DOTFILES_DIR/scripts/link.sh"

setup_git_user() {
  if $CI_MODE; then
    git config --global user.name "CI User"
    git config --global user.email "ci@example.com"
    return
  fi
  if [ -z "$(git config --global user.name 2>/dev/null)" ]; then
    read -rp "Git user name: " git_name
    read -rp "Git email: " git_email
    git config --global user.name "$git_name"
    git config --global user.email "$git_email"
    info "Git user configured"
  fi
}

setup_git_user

info "Done! Restart your terminal or run: source ~/.zshrc"
