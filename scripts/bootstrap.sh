#!/usr/bin/env bash

install_packages_ubuntu() {
  info "Updating apt..."
  sudo apt-get update -qq

  local packages=(
    git curl wget unzip tar build-essential
    zsh
    ripgrep fd-find bat
    python3 python3-pip nodejs npm
    fontconfig
    neovim fzf eza zoxide
    git-delta
    shellcheck shfmt
  )

  sudo apt-get install -y "${packages[@]}"

  if command -v batcat &>/dev/null && ! command -v bat &>/dev/null; then
    sudo ln -sf /usr/bin/batcat /usr/local/bin/bat
  fi
}

install_packages_macos() {
  if ! command -v brew &>/dev/null; then
    info "Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  fi

  brew install \
    git curl wget \
    zsh \
    ripgrep fd bat eza fzf zoxide \
    tmux neovim \
    python node \
    lazygit lazydocker delta \
    just bottom sd xh tokei \
    uv mise atuin \
    starship
}

install_nerd_font() {
  local font_dir
  if [ "$OS" = "macos" ]; then
    font_dir="$HOME/Library/Fonts"
  else
    font_dir="$HOME/.local/share/fonts"
    mkdir -p "$font_dir"
  fi

  if [ ! -f "$font_dir/JetBrainsMonoNerdFont-Regular.ttf" ]; then
    info "Installing JetBrainsMono Nerd Font..."
    local url="https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip"
    curl -fsSL "$url" -o /tmp/JetBrainsMono.zip
    unzip -q /tmp/JetBrainsMono.zip -d "$font_dir" '*.ttf'
    rm /tmp/JetBrainsMono.zip
    fc-cache -f 2>/dev/null || true
    info "Font installed"
  fi
}

install_rust() {
  if ! command -v rustc &>/dev/null; then
    info "Installing Rust..."
    curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
  fi
}

install_standalone_tools() {
  if ! command -v starship &>/dev/null; then
    curl -sS https://starship.rs/install.sh | sh -s -- --yes
  fi

  if ! command -v uv &>/dev/null; then
    info "Installing uv..."
    curl -LsSf https://astral.sh/uv/install.sh | sh
  fi

  if ! command -v mise &>/dev/null; then
    info "Installing mise..."
    curl https://mise.run | sh
  fi

  if ! command -v atuin &>/dev/null; then
    info "Installing atuin..."
    curl -LsSf https://setup.atuin.sh | sh
    touch "$HOME/.bash_history" 2>/dev/null || true
    echo "n" | atuin import auto 2>/dev/null || true
  fi
}

install_cargo_tools() {
  export CARGO_HOME="$HOME/.cargo"
  export PATH="$CARGO_HOME/bin:$PATH"

  if ! command -v cargo-binstall &>/dev/null; then
    info "Installing cargo-binstall..."
    cargo install cargo-binstall --quiet 2>/dev/null
  fi

  for tool in just bottom sd xh tokei; do
    if ! command -v "$tool" &>/dev/null; then
      info "Installing $tool..."
      cargo binstall -y "$tool" --quiet 2>/dev/null || cargo install "$tool" --quiet 2>/dev/null
    fi
  done
}

install_lazygit() {
  if ! command -v lazygit &>/dev/null; then
    local LG_VERSION
    LG_VERSION=$(curl -s "https://api.github.com/repos/jesseduffield/lazygit/releases/latest" | grep '"tag_name"' | sed 's/.*"v\(.*\)".*/\1/')
    curl -Lo /tmp/lazygit.tar.gz "https://github.com/jesseduffield/lazygit/releases/latest/download/lazygit_${LG_VERSION}_Linux_x86_64.tar.gz"
    tar xf /tmp/lazygit.tar.gz -C /tmp lazygit
    sudo install /tmp/lazygit /usr/local/bin
    rm -f /tmp/lazygit /tmp/lazygit.tar.gz
  fi

  if ! command -v lazydocker &>/dev/null; then
    local LD_VERSION
    LD_VERSION=$(curl -s "https://api.github.com/repos/jesseduffield/lazydocker/releases/latest" | grep '"tag_name"' | sed 's/.*"v\(.*\)".*/\1/')
    curl -Lo /tmp/lazydocker.tar.gz "https://github.com/jesseduffield/lazydocker/releases/latest/download/lazydocker_${LD_VERSION}_Linux_x86_64.tar.gz"
    tar xf /tmp/lazydocker.tar.gz -C /tmp lazydocker
    sudo install /tmp/lazydocker /usr/local/bin
    rm -f /tmp/lazydocker /tmp/lazydocker.tar.gz
  fi
}

set_default_shell() {
  if [ "${CI_MODE:-false}" = "true" ]; then
    return
  fi
  if [ "$SHELL" != "$(which zsh)" ]; then
    info "Changing default shell to zsh..."
    chsh -s "$(which zsh)"
  fi
}

export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$PATH"

case "$OS" in
  linux)
    install_packages_ubuntu
    install_rust
    install_standalone_tools
    install_cargo_tools
    install_lazygit
    install_nerd_font
    ;;
  macos)
    install_packages_macos
    install_nerd_font
    ;;
esac

set_default_shell
info "Bootstrap complete"
