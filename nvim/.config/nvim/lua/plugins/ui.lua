-- Cursor e Transparência
require("smear_cursor").setup({})
require("transparent").setup({
    exclude_groups = { "CursorLine" }
})
vim.keymap.set("n", "<leader>ut", "<cmd>TransparentToggle<CR>", { desc = "toggle transparent mode in neovim", silent = true })

-- Integração Tmux Navigator (usando API nativa)
vim.g.tmux_navigator_no_mappings = 1

local set = vim.keymap.set
set("n", "<C-h>", "<cmd>TmuxNavigateLeft<CR>", { silent = true, desc = "Mover para o painel esquerdo" })
set("n", "<C-j>", "<cmd>TmuxNavigateDown<CR>", { silent = true, desc = "Mover para o painel de baixo" })
set("n", "<C-k>", "<cmd>TmuxNavigateUp<CR>", { silent = true, desc = "Mover para o painel de cima" })
set("n", "<C-l>", "<cmd>TmuxNavigateRight<CR>", { silent = true, desc = "Mover para o painel direito" })
