# nvim_debian

[Neovim](https://neovim.io) config for Debian servers, managed with [packer.nvim](https://github.com/wbthomason/packer.nvim).

Part of [dotfiles_debian](https://github.com/techeddie/dotfiles_debian). The installer there sets up Neovim, this config and all plugins.

## Features

- File tree ([nvim-tree](https://github.com/nvim-tree/nvim-tree.lua)), buffer line and status line ([bufferline](https://github.com/akinsho/bufferline.nvim), [lualine](https://github.com/nvim-lualine/lualine.nvim))
- Fuzzy search with [fzf.vim](https://github.com/junegunn/fzf.vim)
- Git signs in the gutter ([gitsigns](https://github.com/lewis6991/gitsigns.nvim)) and [lazygit](https://github.com/kdheepak/lazygit.nvim) in a floating window
- [lf](https://github.com/ptzz/lf.vim) file manager, floating terminal ([vim-floaterm](https://github.com/voldikss/vim-floaterm))
- Completion with [nvim-cmp](https://github.com/hrsh7th/nvim-cmp) and [LuaSnip](https://github.com/L3MON4D3/LuaSnip)
- Start screen ([vim-startify](https://github.com/mhinz/vim-startify)), [undotree](https://github.com/mbbill/undotree), [nvim-spectre](https://github.com/windwp/nvim-spectre) for search and replace
- Color schemes: tokyonight, rose-pine, onedark, gruvbox, dracula, codedark. Pick one in `lua/config/colorscheme.lua`

## Requirements

| Tool | Note |
|---|---|
| Neovim | latest stable release (tested with 0.12). Debian 12's package (0.7) is too old |
| git | plugin downloads |
| fzf | `:Files`, `:Lines`, `:History` |
| lazygit, lf | `:LazyGit`, `:Lf` |
| build-essential, ripgrep, unzip | plugin builds and search |

## Install

Recommended: use [dotfiles_debian](https://github.com/techeddie/dotfiles_debian).

Standalone:

```bash
# Build and search tools used by plugins
sudo apt-get update && sudo apt-get install -y git curl build-essential ripgrep unzip

# Map machine arch to neovim asset name
case "$(uname -m)" in x86_64) NVIM_ARCH=x86_64 ;; aarch64) NVIM_ARCH=arm64 ;; esac

# Install latest stable Neovim to /opt/nvim and link into PATH
curl -fLo /tmp/nvim.tar.gz "https://github.com/neovim/neovim/releases/latest/download/nvim-linux-${NVIM_ARCH}.tar.gz"
sudo rm -rf /opt/nvim
sudo mkdir -p /opt/nvim
sudo tar -xzf /tmp/nvim.tar.gz -C /opt/nvim --strip-components=1
sudo ln -sf /opt/nvim/bin/nvim /usr/local/bin/nvim
rm /tmp/nvim.tar.gz

# Clone config and link into ~/.config
mkdir -p ~/opt/dotfiles_debian ~/.config
git clone https://github.com/techeddie/nvim_debian.git ~/opt/dotfiles_debian/nvim_debian
ln -sfn ~/opt/dotfiles_debian/nvim_debian ~/.config/nvim

# First start: installs packer and all plugins, quits when done
nvim --headless -c 'autocmd User PackerComplete quitall'
```

If plugins are missing later, run `:PackerSync` inside Neovim.

## Key bindings

Leader is `Space`. Selection of the most used mappings, all mappings are in `lua/config/keymaps.lua`.

| Key | Action |
|---|---|
| `jk` / `kj` | leave insert mode |
| `Ctrl-s` / `ss` | save |
| `q` / `<leader>x` | close buffer, keep window |
| `Ctrl-k` | quit all **without saving** |
| `Shift-h` / `Shift-l` | previous / next buffer |
| `Tab` / `Shift-Tab` | next / previous window |
| `gh` `gj` `gk` `gl` | move between windows |
| `<leader>vs` / `<leader>hs` | vertical / horizontal split |
| `<leader>e` / `Ctrl-n` | file tree |
| `Ctrl-f` / `Alt-f` | fzf: search lines in open buffers |
| `Ctrl-h` | fzf: file history |
| `<leader>g` / `Alt-g` | lazygit for current file |
| `<leader>l` / `Alt-l` | lf |
| `<leader>t` | floating terminal |
| `Shift-u` / `Alt-2` | undotree |
| `<leader>m` / `Alt-m` | start screen |
| `<leader>nn` / `<leader>bb` | next / previous git hunk |
| `<leader>y` | duplicate line |

Deletes (`d`, `c`, `C`) don't overwrite the default register, so `p` still pastes the last yank.

## Structure

```
init.lua                 entry point
lua/config/settings.lua  options
lua/config/keymaps.lua   key mappings
lua/config/plugins.lua   plugin list (packer)
lua/config/colorscheme.lua
lua/config/autocmds.lua
lua/config/alias.lua     custom commands
lua/plugconfig/          per-plugin setup
```

`lua/plugconfig/` also contains configs for LSP (mason), Treesitter and Telescope. They are not loaded from `init.lua` at the moment, so the config stays light on servers.

## Reset plugins

```bash
# Remove all installed plugins and packer itself
rm -rf ~/.local/share/nvim/site/pack/packer

# Reinstall on next start
nvim --headless -c 'autocmd User PackerComplete quitall'
```

## Uninstall Neovim

```bash
# Remove binary, link and plugin data
sudo rm -rf /opt/nvim /usr/local/bin/nvim
rm -rf ~/.local/share/nvim ~/.local/state/nvim ~/.cache/nvim
```
