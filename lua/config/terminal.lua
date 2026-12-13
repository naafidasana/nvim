local term = { buf = -1, win = -1 }

local function toggle()
  if vim.api.nvim_win_is_valid(term.win) then
    vim.api.nvim_win_hide(term.win)
    return
  end

  if not vim.api.nvim_buf_is_valid(term.buf) then
    term.buf = vim.api.nvim_create_buf(false, true)
  end

  local width = math.floor(vim.o.columns * 0.8)
  local height = math.floor(vim.o.lines * 0.8)
  term.win = vim.api.nvim_open_win(term.buf, true, {
    relative = "editor",
    width = width,
    height = height,
    row = math.floor((vim.o.lines - height) / 2),
    col = math.floor((vim.o.columns - width) / 2),
    title = " Terminal ",
    title_pos = "center",
  })

  if vim.bo[term.buf].buftype ~= "terminal" then
    vim.fn.jobstart(vim.o.shell, { term = true })
    vim.api.nvim_create_autocmd("TermClose", {
      buf = term.buf,
      once = true,
      callback = function()
        vim.schedule(function()
          if vim.api.nvim_buf_is_valid(term.buf) then
            vim.api.nvim_buf_delete(term.buf, { force = true })
          end
        end)
      end,
    })
  end
  vim.cmd.startinsert()
end

vim.keymap.set({ "n", "t" }, "<C-/>", toggle, { desc = "Toggle floating terminal" })
vim.keymap.set({ "n", "t" }, "<C-_>", toggle, { desc = "Toggle floating terminal" })
