require("mason").setup()

vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
vim.keymap.set("n", "<leader>f", vim.lsp.buf.format, { desc = "Format Local buffer" })
vim.keymap.set("n", "<leader>df", vim.diagnostic.open_float, { desc = "Show line diagnostics" })

vim.diagnostic.config({
    virtual_text = true,
})

local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities = vim.tbl_deep_extend("force", capabilities, require("mini.completion").get_lsp_capabilities())

vim.lsp.config("*", { capabilities = capabilities })

vim.lsp.config("lua_ls", {
    settings = {
        Lua = {
            diagnostics = {
                globals = {
                    "vim"
                }
            },
        },
    },
})
--
-- vim.lsp.config("ruff", {
--     on_init = function(client)
--         if client.name == "ruff" then
--             client.server_capabilities.hoverProvider = false
--         end
--     end,
-- })

-- ==========================================================================
-- CONFIGURAÇÃO DO BASEDPYRIGHT (Corta o mal pela raiz)
-- ==========================================================================
local python_capabilities = vim.tbl_deep_extend("force", {}, capabilities)
python_capabilities.window = {
    workDoneProgress = false, -- Diz ao servidor para NUNCA mandar progresso de indexação
}

vim.lsp.config("basedpyright" or "pyright", {
    capabilities = python_capabilities,
})
-- ==========================================================================

-- -- ==========================================================================
-- NOTIFICAÇÃO ÚNICA PARA PYTHON (Ao carregar o LSP)
-- ==========================================================================

vim.lsp.config("clangd", {
    cmd = {
        "clangd",
        "--background-index",
        "--clang-tidy",
        "--header-insertion=never",
        "--completion-style=detailed",
    }
})

vim.api.nvim_create_autocmd("LspAttach", {
    desc = "Notifica apenas uma vez quando o Basedpyright se conectar",
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)

        -- Verifica se o LSP que acabou de ligar é o Basedpyright
        if client and client.name == "basedpyright" then
            -- Dispara uma notificação limpa usando o mini.notify nativo
            require("mini.notify").make_notify()("Basedpyright carregado e pronto!", vim.log.levels.INFO)
        end
    end,
})



vim.lsp.enable({
    "lua_ls",
    "gopls",
    "rust_analyzer",
    -- "pyright"
    "basedpyright",
    -- "ruff"
    "clangd"
})
