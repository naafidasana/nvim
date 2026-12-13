local group = vim.api.nvim_create_augroup("user_config", { clear = true })
local autocmd = vim.api.nvim_create_autocmd

autocmd({ "TextYankPost", "TextPutPost" }, {
  group = group,
  callback = function()
    vim.hl.hl_op({ higroup = "Visual", timeout = 200 })
  end,
})

autocmd("BufReadPost", {
  group = group,
  callback = function(ev)
    local mark = vim.api.nvim_buf_get_mark(ev.buf, '"')
    local lines = vim.api.nvim_buf_line_count(ev.buf)
    if mark[1] > 0 and mark[1] <= lines and vim.bo[ev.buf].filetype ~= "gitcommit" then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

autocmd("VimResized", {
  group = group,
  command = "tabdo wincmd =",
})

autocmd("FileType", {
  group = group,
  pattern = { "lua", "json", "yaml", "toml", "cmake" },
  callback = function()
    vim.bo.shiftwidth = 2
    vim.bo.tabstop = 2
    vim.bo.softtabstop = 2
  end,
})
