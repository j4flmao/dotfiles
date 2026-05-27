# Dotfiles

Zero-dependency development environment for Ubuntu Linux. Clone and run.

## Prerequisites

- Ubuntu 22.04+
- Git

## Quick Start

```bash
git clone https://github.com/j4flmao/dotfile.git ~/dotfiles
cd ~/dotfiles && ./install.sh
```

The installer will:
1. Install system packages (neovim, fzf, ripgrep, bat, eza, zoxide, ...)
2. Install Rust toolchain (rustc, cargo)
3. Install standalone tools (starship, uv, mise, atuin)
4. Install cargo tools (just, bottom, sd, xh, tokei)
5. Install lazygit, lazydocker
6. Install JetBrainsMono Nerd Font
7. Create symlinks for all config files

After completion: `source ~/.zshrc` or open a new terminal.

## Structure

```
~/dotfiles/
├── install.sh           # Entry point — run this
├── scripts/
│   ├── bootstrap.sh     # Package installation
│   ├── link.sh          # Symlink creation
│   ├── update.sh        # Update packages
│   └── detect.sh        # OS detection
├── shell/               # Zsh config (zshrc, aliases, functions)
├── nvim/                # Neovim config (lazy.nvim)
├── tmux/                # Tmux config
├── git/                 # Git config
├── themes/              # Starship, Catppuccin
├── config/              # Tool configs
│   ├── bottom/          # Bottom system monitor
│   ├── mise/            # Mise version manager
│   └── ssh/             # SSH config template
├── local/               # Machine-local overrides (git-ignored)
└── hosts/               # Per-machine config
```

## What's Included

| Component | Details |
|-----------|---------|
| **Zsh** | Aliases, utility functions, syntax highlighting, autosuggestions, starship prompt, zoxide, atuin shell history, mise |
| **Neovim** | lazy.nvim, Mason LSP manager, blink.cmp, conform.nvim, snacks.nvim, Telescope, Treesitter, Catppuccin theme |
| **Tmux** | Catppuccin theme, TPM, resurrect/continuum session persistence |
| **Git** | delta diff viewer, global gitignore/gitattributes, aliases |

### LSP Servers

Automatically installed by Mason on first nvim launch:

lua_ls, pyright, ts_ls, rust_analyzer, gopls, bashls, jsonls, yamlls, html, cssls, tailwindcss, marksman, clangd

## Neovim Keymaps

| Key | Action |
|-----|--------|
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep |
| `<leader>fb` | List buffers |
| `<leader>fr` | Recent files |
| `<leader>e` | Toggle file explorer |
| `<leader>o` | Focus file explorer |
| `<C-s>` | Save file |
| `<leader>qq` | Quit all |
| `gd` | Go to definition |
| `gr` | Find references |
| `K` | Hover documentation |
| `<leader>ca` | Code action |
| `<leader>cr` | Rename symbol |
| `<leader>cf` | Format file |
| `<leader>gg` | Open LazyGit |
| `<C-\>` | Toggle terminal |
| `<Tab>` / `<S-Tab>` | Next / previous buffer |
| `<leader>bd` | Delete buffer |
| `<leader>z` | Zen mode |
| `<leader>u` | Undo tree |
| `<leader>xx` | Diagnostics list (Trouble) |
| `<leader>l` | Lazy plugin manager |

### Window Navigation

| Key | Action |
|-----|--------|
| `<C-h>` | Left window |
| `<C-j>` | Lower window |
| `<C-k>` | Upper window |
| `<C-l>` | Right window |
| `<leader>wv` | Vertical split |
| `<leader>ws` | Horizontal split |

## Zsh Functions

| Command | Description |
|---------|-------------|
| `mkcd foo` | Create directory and cd into it |
| `fcd` | Fuzzy cd with fzf |
| `fvim` | Fuzzy open file with nvim |
| `extract archive.tar.gz` | Extract any archive |
| `port 3000` | Kill process on port |
| `update` | Update dotfiles and tools |

## Tmux Keymaps

| Key | Action |
|-----|--------|
| `Ctrl+a` | Prefix key |
| `prefix + \` | Horizontal split |
| `prefix + -` | Vertical split |
| `prefix + h/j/k/l` | Navigate panes |
| `prefix + H/J/K/L` | Resize panes |
| `prefix + r` | Reload config |
| `prefix + I` | Install TPM plugins |

## Update

```bash
cd ~/dotfiles && ./scripts/update.sh
```

Or run the `update` command in zsh.
