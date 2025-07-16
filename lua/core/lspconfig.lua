local mason = require("mason")
local mason_lspconfig = require("mason-lspconfig")

mason.setup()

local lspconfig = require("lspconfig")

local capabilities = require("cmp_nvim_lsp").default_capabilities()

-- ADD NEW LSPS HERE
local servers = {
    "pyright", "lua_ls", "gopls"
}

mason_lspconfig.setup({
    ensure_installed = servers,
    automatic_installation = false,
})

for _, server in ipairs(servers) do
    local opts = {
        capabilities = capabilities,
        on_attach = function(client, bufnr)

            local bufopts = { noremap = true, silent = true, buffer = bufnr }
            vim.keymap.set("n", "gd", vim.lsp.buf.definition, bufopts)
            vim.keymap.set("n", "K", vim.lsp.buf.hover, bufopts)
            vim.keymap.set("n", "gr", vim.lsp.buf.references, bufopts)
            vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, bufopts)
        end,
    }

    if server == "lua_ls" then
        opts.settings = {
            Lua = {
                diagnostics = {
                    globals = { "vim" },
                },
                workspace = {
                    library = vim.api.nvim_get_runtime_file("", true),
                    checkThirdParty = false,
                },
                telemetry = {
                    enable = true,
                },
            },
        }
    elseif server == "pyright" then
        opts.settings = {
            python = {
                analysis = {
                    typeCheckingMode = "basic",
                    reportUnboundVariable = "none",
                },
            },
        }
    elseif server == "gopls" then
        opts.settings = {
            gopls = {
                analyses = {
                    unusedparams = true,
                    shadow =  true,
                },
                staticcheck = true,
            },

        }
    end

    lspconfig[server].setup(opts)
end
