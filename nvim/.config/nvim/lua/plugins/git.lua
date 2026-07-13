require('gitsigns').setup({
    signs = {
        add          = { text = '│' },
        change       = { text = '│' },
        delete       = { text = '_' },
        topdelete    = { text = '‾' },
        changedelete = { text = '~' },
    },
})

local set = vim.keymap.set
set('n', '<leader>gb', ':Gitsigns toggle_current_line_blame<CR>', { desc = "Toggle Git Blame na linha" })
set('n', '<leader>gp', ':Gitsigns preview_hunk<CR>', { desc = "Preview do Hunk (Diff) em Float" })
