#!/usr/bin/env bash

GREEN='\033[0;32m'; NC='\033[0m'
info() { echo -e "${GREEN}[dotfiles]${NC} $*"; }

THEME="${1:-mocha}"

info "Syncing Catppuccin $THEME theme..."

if command -v alacritty &>/dev/null; then
  cat > "$HOME/.config/alacritty/catppuccin-mocha.toml" << 'TOML'
[colors.primary]
background = "#1e1e2e"
foreground = "#cdd6f4"

[colors.normal]
black   = "#45475a"
red     = "#f38ba8"
green   = "#a6e3a1"
yellow  = "#f9e2af"
blue    = "#89b4fa"
magenta = "#f5c2e7"
cyan    = "#94e2d5"
white   = "#bac2de"

[colors.bright]
black   = "#585b70"
red     = "#f38ba8"
green   = "#a6e3a1"
yellow  = "#f9e2af"
blue    = "#89b4fa"
magenta = "#f5c2e7"
cyan    = "#94e2d5"
white   = "#a6adc8"
TOML
fi

mkdir -p "$(bat --config-dir)/themes"
if [ ! -f "$(bat --config-dir)/themes/Catppuccin-mocha.tmTheme" ]; then
  curl -fsSL \
    "https://raw.githubusercontent.com/catppuccin/bat/main/themes/Catppuccin%20Mocha.tmTheme" \
    -o "$(bat --config-dir)/themes/Catppuccin-mocha.tmTheme"
  bat cache --build
fi

info "Theme synced"
