-- Carrega módulos que usam as opções padrão
local simple_mini_modules = {
    "pairs", "comment", "icons", "statusline", 
    "cmdline", "surround", "pick", "extra"
}
for _, mod in ipairs(simple_mini_modules) do
    require("mini." .. mod).setup()
end

-- Configurações específicas
require("mini.completion").setup({
    lsp_completion = {
        auto_setup = true,
        process_items = function(items, base)
            return MiniCompletion.default_process_items(items, base, { filtersort = "fuzzy" })
        end,
    },
    mappings = { fallback_action = "<Tab>" }
})

require("mini.notify").setup({
    content = { format = function(notif) return notif.msg end },
})

require("mini.files").setup({
    mappings = { go_in = "<CR>", go_out = "-" }
})

local MiniSnippets = require("mini.snippets")
MiniSnippets.setup({
    snippets = { MiniSnippets.gen_loader.from_lang() },
})
MiniSnippets.start_lsp_server({ match = false })

-- Keymaps associados ao Mini
local set = vim.keymap.set
set("n", "<leader>pf", function() MiniPick.builtin.files() end, { desc = "Mini File Picker" })
set("n", "<leader>pg", function() MiniPick.builtin.grep({ pattern = vim.fn.expand("<cword>") }) end, { desc = "Mini Grep Picker" })
set("n", "<leader>xx", function() MiniExtra.pickers.diagnostic() end, { desc = "Mini Diagnostics" })
set("n", "<leader>pk", function() MiniExtra.pickers.keymaps() end, { desc = "Mini Keymaps" })
set("n", "<leader>ue", "<cmd>lua MiniFiles.open()<CR>", { desc = "Toggle mini file explorer" })

-- Auto-completion tab behavior
set('i', '<Tab>', function() return vim.fn.pumvisible() == 1 and "<C-n>" or "<Tab>" end, { expr = true, replace_keycodes = true })
set('i', '<S-Tab>', function() return vim.fn.pumvisible() == 1 and "<C-p>" or "<S-Tab>" end, { expr = true, replace_keycodes = true })
