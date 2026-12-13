local parsers = {
  "bash",
  "c",
  "cmake",
  "cpp",
  "diff",
  "doxygen",
  "gitcommit",
  "json",
  "lua",
  "make",
  "markdown",
  "markdown_inline",
  "python",
  "query",
  "regex",
  "rust",
  "toml",
  "vim",
  "vimdoc",
  "yaml",
}

local ts = require("nvim-treesitter")

local function install_parsers()
  if vim.fn.executable("tree-sitter") == 1 then
    ts.install(parsers)
  end
end

install_parsers()
vim.api.nvim_create_autocmd("User", {
  pattern = "MasonToolInstalled",
  callback = function(ev)
    if ev.data == "tree-sitter-cli" then
      install_parsers()
    end
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("user_treesitter", { clear = true }),
  callback = function(ev)
    if not pcall(vim.treesitter.start, ev.buf) then
      return
    end
    local lang = vim.treesitter.language.get_lang(vim.bo[ev.buf].filetype)
    if lang and vim.treesitter.query.get(lang, "indents") then
      vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})
