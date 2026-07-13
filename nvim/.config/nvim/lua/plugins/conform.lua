local conform = require("conform")

conform.setup({
    formatters_by_ft = {
        lua = { "stylua" },
        python = { "isort", "black" },
        javascript = { "prettier" },
        typescript = { "prettier" },
        go = { "goimports", "gofmt" },
        c = { "clang-format" },
        rust = { "rustfmt" },
    },
    format_on_save = {
        timeout_ms = 500,
        lsp_fallback = true, -- Se não achar o formatter, usa o LSP
    },
})

vim.keymap.set({ "n", "v" }, "<leader>f", function()
    conform.format({ lsp_fallback = true, async = false, timeout_ms = 500 })
end, { desc = "Formatar arquivo ou seleção" })
