local function get_project_rustanalyzer_settings()
    local handle = io.open(vim.fn.resolve(vim.fn.getcwd() .. "/./.rust-analyzer.json"))
    if not handle then
        return {}
    end
    local out = handle:read("*a")
    handle:close()
    local config = vim.json.decode(out)
    if type(config) == "table" then
        return config
    end

    return {}
end


return function()
    require("lspconfig")["rust_analyzer"].setup {
        capabilities = require("cmp_nvim_lsp").default_capabilities(),
        on_attach = function() end,
        settings = {
            ["rust-analyzer"] = vim.tbl_deep_extend(
                "force",
                {
                    check = {
                        command = "clippy"
                    },
                    diagnostics = {
                        enable = true,
                    },
                    inlayHints = {
                        chainingHints = true,
                        parameterHints = true,
                        typeHints = true
                    }
                },
                get_project_rustanalyzer_settings()
            )
        }
    }
end
