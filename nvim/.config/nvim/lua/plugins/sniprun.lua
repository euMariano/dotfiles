require("sniprun").setup({
    selected_interpreters = {},
    repl_enable = {},
    inline_messages = true,
})

local set = vim.keymap.set
set("v", "<leader>r", ":'<,'>SnipRun<CR>", { silent = true, desc = "Executar exatamente o trecho selecionado" })
set("n", "<leader>r", "<cmd>SnipRun<CR>", { desc = "Executar linha atual" })
