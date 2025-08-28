-- Set <Space> as leader key
vim.g.mapleader = " "
vim.g.maplocalleader = " "



-- Toggle focus between Neo-tree and the current file
vim.keymap.set("n", "<leader>E", function()
  if vim.bo.filetype == "neo-tree" then
    vim.cmd.wincmd("p") -- go back to previous window
  else
    vim.cmd("Neotree focus") -- focus Neo-tree
  end
end, { desc = "Toggle focus Neo-tree <-> File" })

-- Example: map <leader>e to toggle Neo-tree
vim.keymap.set("n", "<leader>e", "<cmd>Neotree toggle<cr>", { desc = "Toggle Neo-tree" })

-- Files
vim.keymap.set("n", "<leader>ff", "<cmd>FzfLua files<cr>", { desc = "Find files" })
vim.keymap.set("n", "<leader>fr", "<cmd>FzfLua oldfiles<cr>", { desc = "Recent files" })
vim.keymap.set("n", "<leader>fb", "<cmd>FzfLua buffers<cr>", { desc = "Find buffers" })

-- Search
vim.keymap.set("n", "<leader>fg", "<cmd>FzfLua live_grep<cr>", { desc = "Grep (live)" })
vim.keymap.set("n", "<leader>fw", "<cmd>FzfLua grep_cword<cr>", { desc = "Find word under cursor" })

-- Git
vim.keymap.set("n", "<leader>gc", "<cmd>FzfLua git_commits<cr>", { desc = "Git commits" })
vim.keymap.set("n", "<leader>gs", "<cmd>FzfLua git_status<cr>", { desc = "Git status" })

-- LSP (if using language servers)
vim.keymap.set("n", "<leader>sd", "<cmd>FzfLua diagnostics_document<cr>", { desc = "Document diagnostics" })
vim.keymap.set("n", "<leader>sD", "<cmd>FzfLua diagnostics_workspace<cr>", { desc = "Workspace diagnostics" })
vim.keymap.set("n", "<leader>sr", "<cmd>FzfLua lsp_references<cr>", { desc = "LSP references" })
vim.keymap.set("n", "<leader>si", "<cmd>FzfLua lsp_implementations<cr>", { desc = "LSP implementations" })

-- Files
vim.keymap.set("n", "<leader>ff", "<cmd>FzfLua files<cr>", { desc = "Find files" })
vim.keymap.set("n", "<leader>fr", "<cmd>FzfLua oldfiles<cr>", { desc = "Recent files" })
vim.keymap.set("n", "<leader>fb", "<cmd>FzfLua buffers<cr>", { desc = "Find buffers" })

-- Search
vim.keymap.set("n", "<leader>fg", "<cmd>FzfLua live_grep<cr>", { desc = "Grep (live)" })
vim.keymap.set("n", "<leader>fw", "<cmd>FzfLua grep_cword<cr>", { desc = "Find word under cursor" })

-- Git
vim.keymap.set("n", "<leader>gc", "<cmd>FzfLua git_commits<cr>", { desc = "Git commits" })
vim.keymap.set("n", "<leader>gs", "<cmd>FzfLua git_status<cr>", { desc = "Git status" })

-- LSP (if using language servers)
vim.keymap.set("n", "<leader>sd", "<cmd>FzfLua diagnostics_document<cr>", { desc = "Document diagnostics" })
vim.keymap.set("n", "<leader>sD", "<cmd>FzfLua diagnostics_workspace<cr>", { desc = "Workspace diagnostics" })
vim.keymap.set("n", "<leader>sr", "<cmd>FzfLua lsp_references<cr>", { desc = "LSP references" })
vim.keymap.set("n", "<leader>si", "<cmd>FzfLua lsp_implementations<cr>", { desc = "LSP implementations" })

vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, {desc="Code actions"})
