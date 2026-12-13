local api = require("nvim-tree.api")

local side = "left"
local width = 25

local function win_config()
  return {
    relative = "editor",
    border = "rounded",
    width = width,
    height = vim.o.lines - vim.o.cmdheight - 4,
    row = 1,
    col = side == "left" and 1 or vim.o.columns - width - 3,
  }
end

require("nvim-tree").setup({
  view = {
    width = width,
    float = {
      enable = true,
      quit_on_focus_loss = false,
      open_win_config = win_config,
    },
  },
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

vim.api.nvim_create_autocmd("VimResized", {
  group = vim.api.nvim_create_augroup("user_explorer", { clear = true }),
  callback = function()
    local win = api.tree.winid()
    if win then
      vim.api.nvim_win_set_config(win, win_config())
    end
  end,
})
