local dap = require('dap')
local dapui = require('dapui')

-- Configuração do DAP UI
dapui.setup()

dap.listeners.after.event_initialized["dapui_config"] = function() dapui.open() end
dap.listeners.before.event_terminated["dapui_config"] = function() dapui.close() end
dap.listeners.before.event_exited["dapui_config"] = function() dapui.close() end

-- Adaptador CodeLLDB
dap.adapters.codelldb = {
    type = 'server',
    port = "${port}",
    executable = {
        command = vim.fn.stdpath("data") .. "/mason/bin/codelldb",
        args = { "--port", "${port}" },
    }
}

-- Configuração do C
dap.configurations.c = {
    {
        name = "Lançar Arquivo (Executable)",
        type = "codelldb",
        request = "launch",
        program = function()
            return vim.fn.input('Caminho para o executável: ', vim.fn.getcwd() .. '/', 'file')
        end,
        cwd = '${workspaceFolder}',
        stopOnEntry = false,
        args = {},
    },
}

-- Keymaps do DAP
local set = vim.keymap.set
set('n', '<F5>', function() dap.continue() end, { desc = 'DAP: Continuar/Iniciar' })
set('n', '<F10>', function() dap.step_over() end, { desc = 'DAP: Avançar (Step Over)' })
set('n', '<F11>', function() dap.step_into() end, { desc = 'DAP: Entrar (Step Into)' })
set('n', '<F12>', function() dap.step_out() end, { desc = 'DAP: Sair (Step Out)' })
set('n', '<leader>b', function() dap.toggle_breakpoint() end, { desc = 'DAP: Alternar Breakpoint' })
set('n', '<leader>du', function() dapui.toggle() end, { desc = 'DAP UI: Alternar Interface' })
