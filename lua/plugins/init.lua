vim.api.nvim_create_autocmd("PackChanged", {
  group = vim.api.nvim_create_augroup("user_pack_hooks", { clear = true }),
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == "nvim-treesitter" and kind == "update" then
      if not ev.data.active then
        vim.cmd.packadd("nvim-treesitter")
      end
      vim.cmd("TSUpdate")
    end
  end,
})

local gh = function(repo)
  return "https://github.com/" .. repo
end

vim.pack.add({
  gh("folke/tokyonight.nvim"),
  gh("nvim-mini/mini.nvim"),
  gh("ibhagwan/fzf-lua"),
  gh("nvim-tree/nvim-tree.lua"),
  gh("lewis6991/gitsigns.nvim"),
  gh("nvim-lua/plenary.nvim"),
  { src = gh("ThePrimeagen/harpoon"), version = "harpoon2" },
  gh("nvim-treesitter/nvim-treesitter"),
  gh("neovim/nvim-lspconfig"),
  gh("mason-org/mason.nvim"),
  { src = gh("saghen/blink.cmp"), version = vim.version.range("1") },
  gh("stevearc/conform.nvim"),
  gh("mfussenegger/nvim-dap"),
  gh("igorlfs/nvim-dap-view"),
  gh("mfussenegger/nvim-dap-python"),
}, { confirm = false })
