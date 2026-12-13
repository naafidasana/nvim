local dap = require("dap")
local map = vim.keymap.set

require("dap-view").setup({ auto_toggle = true })

dap.adapters.codelldb = {
  type = "executable",
  command = "codelldb",
}

dap.configurations.cpp = {
  {
    name = "Launch executable",
    type = "codelldb",
    request = "launch",
    program = function()
      return vim.fn.input("Executable: ", vim.fn.getcwd() .. "/", "file")
    end,
    args = function()
      return vim.split(vim.fn.input("Arguments: "), " ", { trimempty = true })
    end,
    cwd = "${workspaceFolder}",
    stopOnEntry = false,
  },
  {
    name = "Attach to process",
    type = "codelldb",
    request = "attach",
    pid = require("dap.utils").pick_process,
  },
}
dap.configurations.c = dap.configurations.cpp
dap.configurations.rust = dap.configurations.cpp

require("dap-python").setup("debugpy-adapter")

vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DiagnosticError" })
vim.fn.sign_define("DapBreakpointCondition", { text = "◆", texthl = "DiagnosticWarn" })
vim.fn.sign_define("DapStopped", { text = "→", texthl = "DiagnosticOk", linehl = "Visual" })

map("n", "<leader>db", dap.toggle_breakpoint, { desc = "Toggle breakpoint" })
map("n", "<leader>dB", function()
  dap.set_breakpoint(vim.fn.input("Condition: "))
end, { desc = "Conditional breakpoint" })
map("n", "<leader>dc", dap.continue, { desc = "Start/continue" })
map("n", "<leader>dn", dap.step_over, { desc = "Step over" })
map("n", "<leader>di", dap.step_into, { desc = "Step into" })
map("n", "<leader>do", dap.step_out, { desc = "Step out" })
map("n", "<leader>dr", dap.run_to_cursor, { desc = "Run to cursor" })
map("n", "<leader>dl", dap.run_last, { desc = "Run last" })
map("n", "<leader>dt", dap.terminate, { desc = "Terminate" })
map("n", "<leader>dv", "<cmd>DapViewToggle<CR>", { desc = "Toggle debug view" })
map({ "n", "x" }, "<leader>dw", "<cmd>DapViewWatch<CR>", { desc = "Watch expression" })
map("n", "<leader>dm", require("dap-python").test_method, { desc = "Debug Python test method" })
