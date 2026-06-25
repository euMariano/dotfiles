vim.pack.add({
	{
		src = "https://github.com/rose-pine/neovim",
		name = "rose-pine",
	},
    {
        src = "https://github.com/nvim-mini/mini.nvim", version = 'stable'
    },
    {
        src = "https://github.com/xiyaowong/transparent.nvim"
    },
    {
        src = "https://github.com/stevearc/oil.nvim"
    },
    {
        src = "https://github.com/sphamba/smear-cursor.nvim"
    },
    {
        src = "https://github.com/rafamadriz/friendly-snippets"
    },
    {
        src = "https://github.com/nvim-treesitter/nvim-treesitter", branch = "main"
    },
    {
        src = "https://github.com/neovim/nvim-lspconfig"
    },
    {
        src = "https://github.com/mason-org/mason.nvim"
    },
    {
        src = "https://github.com/michaelb/sniprun",
        monitor = function(ctx)
            vim.fn.system({"sh", ctx.dir .. "/install.sh"})
        end
    },
    {
        src = "https://github.com/christoomey/vim-tmux-navigator"
    }
})

require("smear_cursor").setup({})
require("mini.pairs").setup({})
require("mini.comment").setup({})
require("mini.icons").setup({})
require("mini.completion").setup({
    lsp_completion = {
        auto_setup = true,
        process_items = function(items, base)
            return MiniCompletion.default_process_items(items, base, {
                filtersort = "fuzzy"
            })
        end,
    },
    mappings = {
        fallback_action = "<Tab>"
    }
})
require("mini.statusline").setup({})
require("mini.notify").setup({
    content = {
        format = function(notif)
            return notif.msg
        end
    },
})
require("mini.files").setup({
    mappings = {
        go_in = "<CR>",
        go_out = "-"
    }
})
require("mini.cmdline").setup({})
require("mini.surround").setup()
require("mini.pick").setup({})
require("mini.extra").setup({})
require("sniprun").setup({
    selected_interpreters = {},
    repl_enable = {},
    inline_messages = true, -- Mostra o erro/resultado na mesma linha se preferir
})

vim.keymap.set("v", "<leader>r", ":'<,'>SnipRun<CR>", { silent = true, desc = "Executar exatamente o trecho selecionado" })vim.keymap.set("n", "<leader>r", "<cmd>SnipRun<CR>", { desc = "Executar linha atual" })
vim.keymap.set("n", "<leader>pf", function() MiniPick.builtin.files() end, {desc = "Mini File Picker"})
vim.keymap.set("n", "<leader>pg", function() MiniPick.builtin.grep({pattern = vim.fn.expand("<cword>")}) end, {desc = "Mini Grep Picker"})
vim.keymap.set("n", "<leader>xx", function() MiniExtra.pickers.diagnostic() end, {desc = "mini diagnostics"})
vim.keymap.set("n", "<leader>pk", function() MiniExtra.pickers.keymaps() end, {desc = "mini keymaps"})
vim.keymap.set("n", "<leader>ut", "<cmd>TransparentToggle<CR>", {desc = "toggle transparent mode in neovim", silent = true})
vim.keymap.set("n", "<leader>ue", "<cmd>lua MiniFiles.open()<CR>", {desc = "Toggle mini file explorer"})
-- Desativa os mappings padrões em VimScript para podermos usar a API do Neovim nativa
vim.g.tmux_navigator_no_mappings = 1

-- Atalhos nativos usando a API Lua do Neovim para navegar entre splits/tmux
vim.keymap.set("n", "<C-h>", "<cmd>TmuxNavigateLeft<CR>", { silent = true, desc = "Mover para o painel esquerdo" })
vim.keymap.set("n", "<C-j>", "<cmd>TmuxNavigateDown<CR>", { silent = true, desc = "Mover para o painel de baixo" })
vim.keymap.set("n", "<C-k>", "<cmd>TmuxNavigateUp<CR>", { silent = true, desc = "Mover para o painel de cima" })
vim.keymap.set("n", "<C-l>", "<cmd>TmuxNavigateRight<CR>", { silent = true, desc = "Mover para o painel direito" })
vim.keymap.set('i', '<Tab>', function()
    if vim.fn.pumvisible() == 1 then
        return "<C-n>"
    else
        return "<Tab>"
    end
end, { expr = true, replace_keycodes = true })

vim.keymap.set('i', '<S-Tab>', function()
    if vim.fn.pumvisible() == 1 then
        return "<C-p>"
    else
        return "<S-Tab>"
    end
end, { expr = true, replace_keycodes = true })

local MiniSnippets = require("mini.snippets")
MiniSnippets.setup ({
    snippets = {
        MiniSnippets.gen_loader.from_lang(),
    },
})

MiniSnippets.start_lsp_server({ match = false})

require("treesitter")
require("lsp")
