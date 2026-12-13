local api = require("nvim-tree.api")

require("nvim-tree").setup({
  view = { side = "left", width = 25 },
  hijack_directories = { enable = false },
  update_focused_file = { enable = true },
  renderer = { group_empty = true },
})

vim.keymap.set("n", "<C-h>", function()
  if vim.bo.filetype == "NvimTree" then
    vim.cmd.wincmd("p")
  else
    api.tree.open({ find_file = true })
  end
end, { desc = "Toggle focus file explorer" })

vim.keymap.set("n", "<leader>e", function()
  api.tree.toggle({ find_file = true, focus = false })
end, { desc = "Toggle file explorer" })

vim.api.nvim_create_autocmd("QuitPre", {
  group = vim.api.nvim_create_augroup("user_explorer", { clear = true }),
  callback = function()
    local tree = api.tree.winid()
    if not tree or vim.api.nvim_get_current_win() == tree then
      return
    end
    local normal = vim.tbl_filter(function(w)
      return vim.api.nvim_win_get_config(w).relative == ""
    end, vim.api.nvim_tabpage_list_wins(0))
    if #normal == 2 then
      api.tree.close()
    end
  end,
})
