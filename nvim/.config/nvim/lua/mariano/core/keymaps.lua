local opts = {noremap = true, silent = true}

vim.g.mapleader = " "

local set = vim.keymap.set

set("n", "<C-c>", "<cmd>nohlsearch<CR>")
set("n", "<leader>5", "<cmd>restart<CR>")

set("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "moves lines down in visual selection" })
set("v", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "moves lines up in visual selection" })
set("n", "<A-j>", "<cmd>m .+1<CR>==", { desc = "Move a linha atual para baixo" })
set("n", "<A-k>", "<cmd>m .-2<CR>==", { desc = "Move a linha atual para cima" })
set("n","x",'"_x"',opts)

set("n", "<leader", "<cmd>Undotree<CR>", { desc = "Toggle Undo Tree" })

vim.diagnostic.config {
    update_in_insert = false,
    severity_sort = true,
    float = {border = 'rounded', source = 'if_many'},
    underline = {severity = {min = vim.diagnostic.severity.WARN} },

    virtual_text = true,
    virtual_lines = false,

    jump = {
        on_jump = function(_, bufnr)
            vim.diagnostic.open_float {
                bufnr = bufnr,
                scope = 'cursor',
                focus = false,
            }
        end,
    },
}

vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })

vim.keymap.set("n", "<leader>fp", function()
    local filePath = vim.fn.expand("%:~")
    vim.fn.setreg("+", filePath)
    print("File path copied to clipboard: " .. filePath)
end, { desc = "Copy file path to clipboard" })

