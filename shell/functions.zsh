mkcd() { mkdir -p "$1" && cd "$1"; }

fcd() {
  local dir
  dir=$(find . -type d -not -path '*/\.*' 2>/dev/null | fzf --preview 'eza --tree --level=2 {}') &&
  cd "$dir"
}

fvim() {
  local file
  file=$(fzf --preview 'bat --style=numbers --color=always {}') &&
  nvim "$file"
}

extract() {
  case "$1" in
    *.tar.bz2) tar xjf "$1" ;;
    *.tar.gz)  tar xzf "$1" ;;
    *.tar.xz)  tar xJf "$1" ;;
    *.zip)     unzip "$1" ;;
    *.gz)      gunzip "$1" ;;
    *.rar)     unrar x "$1" ;;
    *.7z)      7z x "$1" ;;
    *)         echo "Cannot extract '$1'" ;;
  esac
}

port() { lsof -i :"$1" 2>/dev/null || ss -tulpn | grep ":$1"; }

sesh() {
  local session
  session=$(tmux list-sessions -F '#{session_name}' 2>/dev/null | fzf --prompt="tmux session: ") &&
  tmux switch-client -t "$session" 2>/dev/null || tmux attach-session -t "$session"
}

update() {
  local os
  case "$(uname -s)" in
    Linux*) os="linux" ;;
    Darwin*) os="macos" ;;
  esac

  echo "[dotfiles] Updating system..."
  case "$os" in
    linux)  sudo apt update && sudo apt upgrade -y ;;
    macos)  brew update && brew upgrade ;;
  esac
  echo "[dotfiles] Updating dotfiles..."
  "$DOTFILES/scripts/update.sh"
}
