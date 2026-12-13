require("tokyonight").setup({ style = "moon" })
vim.cmd.colorscheme("tokyonight")

require("mini.icons").setup()
MiniIcons.mock_nvim_web_devicons()

require("mini.statusline").setup()
require("mini.tabline").setup()
require("mini.bufremove").setup()

function _G.tabline_with_explorer()
  local prefix = ""
  local tree = require("nvim-tree.api").tree.winid()
  if tree and vim.fn.win_screenpos(tree)[2] == 1 then
    prefix = "%#NvimTreeNormal#" .. string.rep(" ", vim.api.nvim_win_get_width(tree) + 1) .. "%<"
  end
  return prefix .. MiniTabline.make_tabline_string()
end
vim.o.tabline = "%!v:lua.tabline_with_explorer()"

vim.api.nvim_create_autocmd({ "WinNew", "WinClosed", "WinResized" }, {
  group = vim.api.nvim_create_augroup("user_tabline", { clear = true }),
  callback = function()
    vim.schedule(vim.cmd.redrawtabline)
  end,
})

local starter = require("mini.starter")
starter.setup({
  evaluate_single = true,
  items = {
    { name = "Find file", action = "FzfLua files", section = "Actions" },
    { name = "Grep text", action = "FzfLua live_grep", section = "Actions" },
    { name = "New file", action = "enew", section = "Actions" },
    { name = "Explorer", action = "NvimTreeOpen", section = "Actions" },
    { name = "Quit", action = "qall", section = "Actions" },
    starter.sections.recent_files(5, true, function(path)
      local dir = vim.fn.fnamemodify(path, ":~:.:h")
      return dir == "." and "" or string.format(" (%s)", dir)
    end),
  },
  footer = "",
  content_hooks = {
    starter.gen_hook.adding_bullet(),
    starter.gen_hook.aligning("center", "center"),
  },
})

vim.api.nvim_create_autocmd("VimEnter", {
  group = vim.api.nvim_create_augroup("user_starter", { clear = true }),
  callback = function()
    if vim.fn.argc() ~= 1 or vim.fn.isdirectory(vim.fn.argv(0)) == 0 then
      return
    end
    local dir_buf = vim.api.nvim_get_current_buf()
    vim.cmd.cd(vim.fn.fnameescape(vim.fn.argv(0)))
    require("nvim-tree.api").tree.toggle({ focus = false })
    starter.open()
    if vim.api.nvim_buf_is_valid(dir_buf) then
      vim.api.nvim_buf_delete(dir_buf, { force = true })
    end
  end,
})

vim.keymap.set("n", "<S-l>", "<cmd>bnext<CR>", { desc = "Next buffer" })
vim.keymap.set("n", "<S-h>", "<cmd>bprevious<CR>", { desc = "Previous buffer" })
vim.keymap.set("n", "<leader>x", function()
  MiniBufremove.delete()
end, { desc = "Close buffer" })
vim.keymap.set("n", "<leader>bo", function()
  local current = vim.api.nvim_get_current_buf()
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if buf ~= current and vim.bo[buf].buflisted then
      MiniBufremove.delete(buf)
    end
  end
end, { desc = "Close other buffers" })

local clue = require("mini.clue")
clue.setup({
  triggers = {
    { mode = "n", keys = "<Leader>" },
    { mode = "x", keys = "<Leader>" },
    { mode = "n", keys = "g" },
    { mode = "x", keys = "g" },
    { mode = "n", keys = "[" },
    { mode = "n", keys = "]" },
    { mode = "n", keys = "z" },
    { mode = "n", keys = "<C-w>" },
    { mode = "n", keys = "'" },
    { mode = "n", keys = "`" },
    { mode = "n", keys = '"' },
    { mode = "i", keys = "<C-r>" },
  },
  clues = {
    { mode = "n", keys = "<Leader>b", desc = "+buffer" },
    { mode = "n", keys = "<Leader>c", desc = "+code" },
    { mode = "n", keys = "<Leader>d", desc = "+debug" },
    { mode = "n", keys = "<Leader>f", desc = "+find" },
    { mode = "n", keys = "<Leader>h", desc = "+git hunk" },
    clue.gen_clues.builtin_completion(),
    clue.gen_clues.g(),
    clue.gen_clues.marks(),
    clue.gen_clues.registers(),
    clue.gen_clues.windows(),
    clue.gen_clues.z(),
  },
  window = { delay = 300 },
})
