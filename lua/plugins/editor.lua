local map = vim.keymap.set

require("mini.pairs").setup()
require("mini.surround").setup()
require("mini.ai").setup()

local fzf = require("fzf-lua")
fzf.setup({ "default-title" })
fzf.register_ui_select()
map("n", "<leader><leader>", fzf.files, { desc = "Find files" })
map("n", "<leader>ff", fzf.files, { desc = "Files" })
map("n", "<leader>fg", fzf.live_grep, { desc = "Live grep" })
map("n", "<leader>fw", fzf.grep_cword, { desc = "Grep word under cursor" })
map("n", "<leader>fb", fzf.buffers, { desc = "Buffers" })
map("n", "<leader>fr", fzf.oldfiles, { desc = "Recent files" })
map("n", "<leader>fh", fzf.helptags, { desc = "Help" })
map("n", "<leader>fk", fzf.keymaps, { desc = "Keymaps" })
map("n", "<leader>fd", fzf.diagnostics_document, { desc = "Document diagnostics" })
map("n", "<leader>fD", fzf.diagnostics_workspace, { desc = "Workspace diagnostics" })
map("n", "<leader>fs", fzf.lsp_document_symbols, { desc = "Document symbols" })
map("n", "<leader>fS", fzf.lsp_live_workspace_symbols, { desc = "Workspace symbols" })
map("n", "<leader>f.", fzf.resume, { desc = "Resume last picker" })

local harpoon = require("harpoon")
harpoon:setup()
map("n", "<leader>a", function()
  harpoon:list():add()
end, { desc = "Harpoon file" })
map("n", "<C-e>", function()
  harpoon.ui:toggle_quick_menu(harpoon:list())
end, { desc = "Harpoon menu" })
for i = 1, 8 do
  map("n", "<leader>" .. i, function()
    harpoon:list():select(i)
  end, { desc = "Harpoon file " .. i })
end

local gitsigns = require("gitsigns")
local git_signs = {
  add = { text = "+" },
  change = { text = "~" },
  delete = { text = "-" },
  topdelete = { text = "-" },
  changedelete = { text = "~" },
  untracked = { text = "+" },
}
gitsigns.setup({
  signs = git_signs,
  signs_staged = git_signs,
  on_attach = function(buf)
    local function bmap(mode, lhs, rhs, desc)
      map(mode, lhs, rhs, { buffer = buf, desc = desc })
    end
    bmap("n", "]h", function()
      gitsigns.nav_hunk("next")
    end, "Next hunk")
    bmap("n", "[h", function()
      gitsigns.nav_hunk("prev")
    end, "Previous hunk")
    bmap("n", "<leader>hs", gitsigns.stage_hunk, "Stage hunk")
    bmap("n", "<leader>hr", gitsigns.reset_hunk, "Reset hunk")
    bmap("n", "<leader>hp", gitsigns.preview_hunk, "Preview hunk")
    bmap("n", "<leader>hb", gitsigns.blame_line, "Blame line")
    bmap("n", "<leader>hd", gitsigns.diffthis, "Diff against index")
  end,
})
