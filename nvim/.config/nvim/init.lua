require("vim._core.ui2").enable({})

require("options")
require("keymaps")
require("commands")
require("pack")

require("rose-pine").setup()
vim.cmd("colorscheme rose-pine")
