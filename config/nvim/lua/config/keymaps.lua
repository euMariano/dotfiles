-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
local opts = { noremap = true, silent = true }
local builtin = require("telescope.builtin")

-- 🔄 Reload config
vim.keymap.set("n", "<leader>u5", ":source %<CR>")

-- 🔽 Mover linhas
vim.keymap.set("n", "<A-j>", ":m .+1<CR>==", opts)
vim.keymap.set("n", "<A-k>", ":m .-2<CR>==", opts)
vim.keymap.set("v", "<A-j>", ":m '>+1<CR>gv=gv", opts)
vim.keymap.set("v", "<A-k>", ":m '<-2<CR>gv=gv", opts)

-- 📑 Selecionar tudo
vim.keymap.set("n", "<C-a>", "gg<S-v>G", { desc = "Select All" })

-- 🪟 Splits
vim.keymap.set("n", "ss", ":split<CR>", opts)
vim.keymap.set("n", "sv", ":vsplit<CR>", opts)

-- 🪟 Navegação entre splits
-- vim.keymap.set("n", "<C-h>", "<C-w>h", opts)
-- vim.keymap.set("n", "<C-j>", "<C-w>j", opts)
-- vim.keymap.set("n", "<C-k>", "<C-w>k", opts)
-- vim.keymap.set("n", "<C-l>", "<C-w>l", opts)

-- 📂 File explorers
-- vim.keymap.set("n", "<leader>ee",, opts, { desc = "Toggle NvimTree" })
-- só usa Oil se estiver instalado
pcall(function()
  vim.keymap.set("n", "<leader>eo", ":Oil<CR>", { desc = "Open Oil file explorer" })
end)

local mariano = "mariano"

-- 🔎 Telescope
vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Find Files" })
vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Live Grep" })
vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Find Buffers" })
vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Find Help" })

-- lua/core/keymaps.lua  (adicione isso)
vim.keymap.set("n", "<leader>rc", function()
  return ":IncRename " .. vim.fn.expand("<cword>")
end, { expr = true, desc = "Incremental Rename" })

vim.keymap.set("n", "<leader>gl", ":LazyGit<CR>", { desc = "lazy git" }, opts)

vim.keymap.set("n", "<leader>uh", ":Hardtime toggle<CR>", opts, { desc = "HardTime toggle" })

vim.keymap.set("n", "<leader>ut", ":TransparentToggle<CR>", opts, { desc = " Transparent Toggle" })

vim.keymap.set("n", "<leader>ud", ":Dbee open<CR>", opts, { desc = "DBee" })
