return  
{{
    "ellisonleao/gruvbox.nvim",
    priority = 1000,
    config = function()
      -- load Gruvbox with your preferred options
      require("gruvbox").setup({
        contrast = "hard", -- "hard", "soft" or leave empty
        transparent_mode = true,
      })
      vim.cmd("colorscheme gruvbox") -- actually apply it
    end,
}}
