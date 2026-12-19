return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      vim.filetype.add({ pattern = { [".*%.blade%.php"] = "blade" } })

      -- Register blade in case it isn't in the parser list (harmless if it is)
      vim.api.nvim_create_autocmd("User", {
        pattern = "TSUpdate",
        callback = function()
          local parsers = require("nvim-treesitter.parsers")
          if not parsers.blade then
            parsers.blade = {
              install_info = {
                url = "https://github.com/EmranMR/tree-sitter-blade",
                branch = "main",
                queries = "queries",
              },
            }
          end
        end,
      })

      require("nvim-treesitter").setup({})
      require("nvim-treesitter").install({
        "lua",
        "python",
        "javascript",
        "typescript",
        "html",
        "css",
        "php",
        "blade",
      })

      -- On main, highlighting is not automatic
      vim.api.nvim_create_autocmd("FileType", {
        callback = function(args)
          pcall(vim.treesitter.start, args.buf)
        end,
      })
    end,
  },
}
