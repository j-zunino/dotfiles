vim.lsp.enable({
    "clangd",
    "cssls",
    "emmet_ls",
    "html",
    "jsonls",
    "lua_ls",
    "nixd",
    "prismals",
    "pyright",
    "qmlls",
    "tailwindcss",
    "tinymist",
    "tsc",
})

local diagnostic_icons = {
    [vim.diagnostic.severity.ERROR] = "■",
    [vim.diagnostic.severity.WARN] = "▲",
    [vim.diagnostic.severity.HINT] = "",
    [vim.diagnostic.severity.INFO] = "󰨐",
}

vim.diagnostic.config({
    float = { border = "single" },
    signs = { text = diagnostic_icons },
    virtual_lines = false,
    virtual_text = {
        prefix = function(diagnostic)
            return diagnostic_icons[diagnostic.severity] or "■"
        end,
    },
})
