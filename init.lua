vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.terminal")

require("plugins")
require("plugins.ui")
require("plugins.editor")
require("plugins.explorer")
require("plugins.treesitter")
require("plugins.lsp")
require("plugins.completion")
require("plugins.format")
require("plugins.debug")
