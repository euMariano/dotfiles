vim.pack.add({
    { src = "https://github.com/rose-pine/neovim", name = "rose-pine" },
    { src = "https://github.com/nvim-mini/mini.nvim", version = "stable" },
    { src = "https://github.com/xiyaowong/transparent.nvim" },
    -- { src = "https://github.com/stevearc/oil.nvim" },
    { src = "https://github.com/sphamba/smear-cursor.nvim" },
    { src = "https://github.com/rafamadriz/friendly-snippets" },
    { src = "https://github.com/nvim-treesitter/nvim-treesitter", branch = "main" },
    { src = "https://github.com/neovim/nvim-lspconfig" },
    { src = "https://github.com/mason-org/mason.nvim" },
    { src = "https://github.com/lewis6991/gitsigns.nvim"},
    -- { src = "https://github.com/mbbill/undotree" }, -- Correção: Adicionado!
    { 
        src = "https://github.com/michaelb/sniprun",
        monitor = function(ctx)
            vim.fn.system({ "sh", ctx.dir .. "/install.sh" })
        end
    },
    { src = "https://github.com/christoomey/vim-tmux-navigator" },
    { src = "https://github.com/mfussenegger/nvim-dap" },
    { src = "https://github.com/rcarriga/nvim-dap-ui" },
    { src = "https://github.com/nvim-neotest/nvim-nio" },
    { src = "https://github.com/mg979/vim-visual-multi" },
    { src = "https://github.com/stevearc/conform.nvim" },
})

require("plugins.ui")
require("plugins.mini")
require("plugins.sniprun")
require("plugins.dap")
require("plugins.git")
require("plugins.conform")
