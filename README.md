# nvim

Personal Neovim config for C++, Python and Rust. Uses the built-in `vim.pack` plugin manager.

## Requirements

- Neovim 0.13+
- git, curl, tar, a C compiler, ripgrep, fzf
- Optional: fd, rustup (`rustup component add rust-analyzer rustfmt clippy`)

## Install

```sh
git clone <repo-url> ~/.config/nvim
nvim
```

On first launch, plugins install at the revisions in `nvim-pack-lock.json`. Mason then installs
clangd, clang-format, basedpyright, ruff, codelldb, debugpy, lua-language-server, stylua and tree-sitter-cli,
and treesitter parsers compile after that. Restart once it settles.

## Maintenance

- `:packupdate` updates plugins (commit the updated lockfile)
- `:Mason` manages language tools
- `:FormatToggle[!]` toggles format-on-save globally (or for the buffer with `!`)
