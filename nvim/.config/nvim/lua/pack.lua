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
            vim.fn.system({ "sh", ctx.dir .. "/install.sh" })
        end
    },
    {
        src = "https://github.com/christoomey/vim-tmux-navigator"
    },
    {
        src = "https://github.com/mfussenegger/nvim-dap",
    },
    {
        src = "https://github.com/rcarriga/nvim-dap-ui",
    },
    {
        src = "https://github.com/nvim-neotest/nvim-nio"
    },
    {
        src = "https://github.com/mg979/vim-visual-multi"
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
require("transparent").setup({
    exclude_groups = {
        "CursorLine"
    }
})
require("sniprun").setup({
    selected_interpreters = {},
    repl_enable = {},
    inline_messages = true, -- Mostra o erro/resultado na mesma linha se preferir
})

vim.keymap.set("v", "<leader>r", ":'<,'>SnipRun<CR>",
    { silent = true, desc = "Executar exatamente o trecho selecionado" })
vim.keymap.set("n", "<leader>r", "<cmd>SnipRun<CR>", { desc = "Executar linha atual" })
vim.keymap.set("n", "<leader>pf", function() MiniPick.builtin.files() end, { desc = "Mini File Picker" })
vim.keymap.set("n", "<leader>pg", function() MiniPick.builtin.grep({ pattern = vim.fn.expand("<cword>") }) end,
    { desc = "Mini Grep Picker" })
vim.keymap.set("n", "<leader>xx", function() MiniExtra.pickers.diagnostic() end, { desc = "mini diagnostics" })
vim.keymap.set("n", "<leader>pk", function() MiniExtra.pickers.keymaps() end, { desc = "mini keymaps" })
vim.keymap.set("n", "<leader>ut", "<cmd>TransparentToggle<CR>",
    { desc = "toggle transparent mode in neovim", silent = true })
vim.keymap.set("n", "<leader>ue", "<cmd>lua MiniFiles.open()<CR>", { desc = "Toggle mini file explorer" })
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
MiniSnippets.setup({
    snippets = {
        MiniSnippets.gen_loader.from_lang(),
    },
})

MiniSnippets.start_lsp_server({ match = false })

local dap = require('dap')
local dapui = require('dapui')

-- 1. Configuração do DAP UI
dapui.setup()

-- Automatizar a abertura e fechamento da interface do debugger
dap.listeners.after.event_initialized["dapui_config"] = function()
    dapui.open()
end
dap.listeners.before.event_terminated["dapui_config"] = function()
    dapui.close()
end
dap.listeners.before.event_exited["dapui_config"] = function()
    dapui.close()
end

-- 2. Configurar o adaptador CodeLLDB (do Mason)
dap.adapters.codelldb = {
    type = 'server',
    port = "${port}",
    executable = {
        -- O Mason instala os binários neste caminho padrão:
        command = vim.fn.stdpath("data") .. "/mason/bin/codelldb",
        args = { "--port", "${port}" },
    }
}

-- 3. Configurar como o C vai rodar o Debugger
dap.configurations.c = {
    {
        name = "Lançar Arquivo (Executable)",
        type = "codelldb",
        request = "launch",
        program = function()
            -- Pergunta dinamicamente qual executável você quer debugar
            return vim.fn.input('Caminho para o executável: ', vim.fn.getcwd() .. '/', 'file')
        end,
        cwd = '${workspaceFolder}',
        stopOnEntry = false,
        args = {},
    },
}

-- 4. Atalhos Essenciais (Keymaps)
vim.keymap.set('n', '<F5>', function() dap.continue() end, { desc = 'DAP: Continuar/Iniciar' })
vim.keymap.set('n', '<F10>', function() dap.step_over() end, { desc = 'DAP: Avançar (Step Over)' })
vim.keymap.set('n', '<F11>', function() dap.step_into() end, { desc = 'DAP: Entrar (Step Into)' })
vim.keymap.set('n', '<F12>', function() dap.step_out() end, { desc = 'DAP: Sair (Step Out)' })
vim.keymap.set('n', '<leader>b', function() dap.toggle_breakpoint() end, { desc = 'DAP: Alternar Breakpoint' })
vim.keymap.set('n', '<leader>du', function() dapui.toggle() end, { desc = 'DAP UI: Alternar Interface' })

require("treesitter")
require("lsp")
