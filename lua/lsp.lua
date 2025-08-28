return {
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      local lspconfig = require("lspconfig")

      lspconfig.clangd.setup {
        capabilities = vim.lsp.protocol.make_client_capabilities(),
        -- optional: specify path to clangd if not in PATH
        -- cmd = { "clangd" },
        -- optional: set flags
        flags = {
          debounce_text_changes = 150,
        },
      }

      -- keymaps for LSP
      local opts = { noremap=true, silent=true }
      vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
      vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
      vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
      vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
      vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
    end
  }
}
