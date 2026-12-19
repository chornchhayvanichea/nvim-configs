-- Colorscheme setup
return {
  {
    "sainnhe/gruvbox-material",
    lazy = false, -- load immediately
    priority = 1000,
    config = function()
      vim.g.gruvbox_material_enable_italic = true
      vim.cmd.colorscheme("gruvbox-material")
    end,
  },
}
--return {
--  "Mofiqul/dracula.nvim",
--  lazy = false,
--  priority = 1000,
--  config = function()
--    vim.cmd("colorscheme dracula-soft")
--  end,
--}
--return {
--  "catppuccin/nvim",
--  name = "catppuccin",
--  priority = 1000,
--  config = function()
--    vim.cmd("colorscheme catppuccin-macchiato")
--  end,
--}
--return {
--  "shaunsingh/nord.nvim",
--  lazy = false,
--  priority = 1000,
--  config = function()
--    vim.cmd("colorscheme nord")
--  end,
--}
-- lazy.nvim
--return {
--  "folke/tokyonight.nvim",
--  lazy = false,
--  priority = 1000,
--  config = function()
--    vim.cmd("colorscheme tokyonight-storm")
--  end,
--}
