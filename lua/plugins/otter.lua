return {
  "jmbuhr/otter.nvim",
  dependencies = { "nvim-treesitter/nvim-treesitter" },
  init = function()
    vim.api.nvim_create_autocmd("FileType", {
      pattern = "blade",
      callback = function()
        require("otter").activate({ "javascript", "css" }, true, true)
      end,
    })
  end,
  opts = {},
}
