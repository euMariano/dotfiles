-- vim.g.mapleader = ' '
-- vim.g.maplocalleader = ' '
--

vim.g.have_nerd_font = true

local o = vim.opt

o.termguicolors = true
o.number = true
o.relativenumber = true
o.mouse = 'a'
o.showmode = true

o.tabstop = 4
o.softtabstop = 4
o.shiftwidth = 4
o.expandtab = true
o.smartindent = true
o.wrap = false

o.swapfile = false
o.backup = false
-- o.undodir = vim.fn.stdpath("data") .. "/undodir"

vim.schedule(function() o.clipboard = 'unnamedplus' end)

o.scrolloff = 8

o.breakindent = true
o.undofile = true

o.ignorecase = true
o.smartcase = true

o.signcolumn = 'yes'

o.list = true
o.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

o.inccommand = 'split'
o.cursorline = true
vim.opt.isfname:append("@-@")

o.updatetime = 250
o.timeoutlen = 300
o.confirm = true

o.virtualedit = "block"

-- vim.api.nvim_create_autocmd("TextYankPost", {
--     group = vim.api.nvim_create_augroup("highlight_yank", { clear = true }),
--     callback = function()
--         vim.hl.on_yank()
--     end,
-- })
