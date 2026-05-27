#!/usr/bin/env bash

link() {
  local src="$DOTFILES_DIR/$1"
  local dst="$2"

  if [ -e "$dst" ] && [ ! -L "$dst" ]; then
    warn "Backing up $dst to $dst.backup"
    mv "$dst" "$dst.backup"
  fi

  mkdir -p "$(dirname "$dst")"
  ln -sfn "$src" "$dst"
  info "  linked: $dst"
}

info "Creating symlinks..."

link "shell/zshrc"             "$HOME/.zshrc"
link "shell/zshenv"            "$HOME/.zshenv"

link "nvim"                    "$HOME/.config/nvim"

link "tmux/tmux.conf"          "$HOME/.tmux.conf"

link "git/gitconfig"           "$HOME/.gitconfig"
link "git/gitignore_global"    "$HOME/.gitignore_global"
link "git/gitattributes"       "$HOME/.gitattributes"

link "themes/starship.toml"    "$HOME/.config/starship.toml"

link "config/bottom"           "$HOME/.config/bottom"
link "config/mise"             "$HOME/.config/mise"

link "config/ssh/config"       "$HOME/.ssh/config"
chmod 600 "$HOME/.ssh/config" 2>/dev/null || true

info "Symlinks created"
