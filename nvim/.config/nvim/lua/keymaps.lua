vim.g.mapleader = " "

local set = vim.keymap.set

vim.keymap.set("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "moves lines down in visual selection" })
vim.keymap.set("v", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "moves lines up in visual selection" })
vim.keymap.set("n", "<A-j>", ":m .+1<CR>==", { desc = "moves current line down" })
vim.keymap.set("n", "<A-k>", ":m .-2<CR>==", { desc = "moves current line up" })

set("x", "p", [["_dP]], {desc = "Paste over selection without loosing yanked text"})
set({"n", "v"}, "<leader>d", [["_d]], {desc = "delete without yanking"})
set("n", "<C-c>", "<cmd>nohl<CR>", {desc = "Clear search highlights", silent = true})
set("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = "Replace word cursor is on globally" })
set("n", "<leader>u", function()
    vim.cmd.packadd("nvim.undotree")
    require("undotree").open()
end, {desc = "Toggle Builtin Undotree"}
)

set({"n"}, "vg", "ggVG", {desc = "select all"})

