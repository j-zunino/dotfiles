return {
    vim.lsp.config("tailwindcss", {
        settings = {
            tailwindCSS = {
                classAttributes = {
                    "class",
                    "className",
                    "class:list",
                    "classList",
                    "ngClass",
                    ".*Variants*",
                    ".*Styles*",
                },
                classFunctions = {
                    "cn",
                    "cva",
                    "clsx",
                    ".*Variants*",
                    ".*Styles*",
                },
            },
        },
    }),
}
