local opt = vim.opt

vim.g.netrw_banner = 0

opt.nu = true
opt.relativenumber = true
opt.cursorline = true

opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4
opt.expandtab = true

opt.wrap = false
opt.smartindent = true
opt.inccommand = "split"

opt.ignorecase = true
opt.smartcase = true
opt.laststatus = 3

opt.swapfile = false
opt.backup = false
opt.undodir = vim.fn.stdpath("data").."/undodir"
opt.undofile = true

opt.completeopt = "menuone,noselect,fuzzy,nosort"
opt.shortmess:append("c")
opt.clipboard:append("unnamedplus")
opt.isfname:append("@-@")
opt.scrolloff = 8

opt.signcolumn = "yes"
-- vim.o.cmdheight = 0
opt.termguicolors = true

opt.updatetime = 250
opt.timeoutlen = 300

vim.api.nvim_create_autocmd("TextYankPost", {
    desc = "Highlight when yanking text",
    callback = function()
        vim.hl.on_yank()
    end
})
