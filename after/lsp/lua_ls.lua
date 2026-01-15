vim.lsp.config("lua_ls", {
    capabilities = require("cmp_nvim_lsp").default_capabilities(),
    on_attach = function() end,
    settings = {
        Lua = {
            diagnostics = {
                globals = { "vim" }
            }
        }
    }
})
