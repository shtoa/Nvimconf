return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      require("nvim-treesitter.configs").setup {
        ensure_installed = { "c", "cpp" },
        highlight = { enable = true },
      }

      -- Force custom parser path to override snap's
      local parser_config = require("nvim-treesitter.parsers").get_parser_configs()
      parser_config.cpp = {
        install_info = {
          url = "https://github.com/tree-sitter/tree-sitter-cpp",
          files = { "src/parser.c", "src/scanner.cc" },
          branch = "master",
        },
      }
    end,
  },
}

