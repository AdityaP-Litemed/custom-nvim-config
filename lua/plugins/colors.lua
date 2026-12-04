local function enable_transparency()
  vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
end

return {
  -- 1. Tokyonight
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      -- Uncomment these if you want to switch back to Tokyonight
      -- vim.cmd.colorscheme "tokyonight"
      -- enable_transparency()
    end
  },

  -- 2. Gruvbox
  {
    "ellisonleao/gruvbox.nvim",
    lazy = false,    -- Load this plugin immediately during startup
    priority = 1000, -- Load this plugin before all others
    config = function()
      require("gruvbox").setup({
        terminal_colors = true,
        undercurl = true,
        underline = true,
        bold = true,
        italic = {
          strings = true,
          emphasis = true,
          comments = true,
          operators = false,
          folds = true,
        },
        strikethrough = true,
        invert_selection = false,
        invert_signs = false,
        invert_tabline = false,
        invert_intend_guides = false,
        inverse = true, 
        contrast = "", 
        palette_overrides = {},
        overrides = {},
        dim_inactive = false,
        -- Note: Gruvbox has its own transparent mode, you can set this to true
        -- instead of using the custom function if you prefer.
        transparent_mode = false, 
      })
      
      -- Activate the colorscheme
      vim.cmd("colorscheme gruvbox")
      
      -- Apply your custom transparency function here if you want it on Gruvbox
      enable_transparency() 
    end,
  },

  -- 3. Lualine
  {
    "nvim-lualine/lualine.nvim",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    opts = {
      options = {
        -- 'auto' automatically detects your active colorscheme (gruvbox or tokyonight)
        theme = 'auto', 
      }
    }
  },
}
