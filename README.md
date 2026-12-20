# nvim

My Neovim config, set up for C++, Python and Rust. Small, built from scratch, and managed with Neovim's built-in plugin manager (`vim.pack`).

The previous LazyVim-based config lives on the [`lazyvim`](../../tree/lazyvim) branch.

## What's included

- **LSP:** clangd (C/C++), basedpyright + ruff (Python), rust-analyzer (Rust), lua_ls
- **Completion:** blink.cmp
- **Formatting on save:** clang-format, ruff, rustfmt, stylua
- **Debugging:** nvim-dap with codelldb (C/C++/Rust) and debugpy (Python)
- **Syntax:** nvim-treesitter
- **Navigation:** fzf-lua for files and grep, nvim-tree as a side panel, harpoon for marked files
- **UI:** tokyonight, buffer tabs, statusline, a welcome screen and key hints (mini.nvim)
- **Git:** gitsigns

## Requirements

- Neovim 0.13 or newer
- git, curl, tar, a C compiler, ripgrep, fzf
- Optional: fd, and rustup for Rust (`rustup component add rust-analyzer rustfmt clippy`)

## Install

```sh
git clone git@github.com:naafidasana/nvim.git ~/.config/nvim
nvim
```

The first launch installs the plugins at the versions pinned in `nvim-pack-lock.json`. Mason then installs the language servers, formatters and debuggers, and the treesitter parsers compile after that. Restart once it finishes.

## Keys

Leader is `Space`. Press it and wait to see what's available.

| Key | Action |
|---|---|
| `Ctrl+h` | Jump between the file explorer and code |
| `<leader>e` | Show/hide the file explorer |
| `Shift+h` / `Shift+l` | Previous/next buffer tab |
| `<leader>x` | Close buffer |
| `<leader>a` | Add file to harpoon |
| `Ctrl+e` | Harpoon menu |
| `<leader>1`–`<leader>8` | Jump to harpoon file 1–8 |
| `<leader><leader>` | Find files |
| `<leader>fg` | Grep project |
| `Ctrl+/` | Toggle floating terminal |
| `gd` / `grr` / `grn` / `gra` | Definition / references / rename / code action |
| `<leader>cf` | Format |
| `<leader>ch` | Switch C++ header/source |
| `<leader>db` | Toggle breakpoint |
| `<leader>dc` | Start/continue debugging |
| `<leader>dn` / `<leader>di` / `<leader>do` | Step over / into / out |

## Maintenance

- `:packupdate` updates plugins, then commit `nvim-pack-lock.json`
- `:Mason` manages language servers and tools
- `:FormatToggle` turns format-on-save off/on (`:FormatToggle!` for the current buffer only)
