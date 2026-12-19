return {
  "echasnovski/mini.pick",
  dependencies = { "echasnovski/mini.extra" },
  version = false,
  lazy = false,
  config = function()
    require("mini.extra").setup()
    require("mini.pick").setup({
      -- ...your existing options unchanged
    })

    vim.keymap.set("n", "<leader>ff", "<cmd>Pick files<cr>")
    vim.keymap.set("n", "<leader>fg", "<cmd>Pick grep_live<cr>")
    vim.keymap.set("n", "<leader>fb", "<cmd>Pick buffers<cr>")
    vim.keymap.set("n", "<leader>fo", "<cmd>Pick oldfiles<cr>")
    vim.keymap.set("n", "<leader>fs", "<cmd>Pick lsp scope='workspace_symbol'<cr>")
    vim.keymap.set("n", "<leader>fd", "<cmd>Pick lsp scope='definition'<cr>")
    vim.keymap.set("n", "<leader>f.", "<cmd>Pick resume<cr>")
  end,
}
