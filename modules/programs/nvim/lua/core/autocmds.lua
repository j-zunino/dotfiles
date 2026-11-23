local api = vim.api

-- Don't auto comment new line
api.nvim_create_autocmd("FileType", {
    callback = function()
        vim.opt_local.formatoptions:remove({ "c", "r", "o" })
    end,
})

-- Highlight on yank
api.nvim_create_autocmd("TextYankPost", {
    callback = function()
        vim.hl.on_yank()
    end,
})

-- Go to last location when opening a buffer
api.nvim_create_autocmd("BufReadPost", {
    callback = function()
        local mark = api.nvim_buf_get_mark(0, '"')
        if mark[1] > 0 then
            pcall(api.nvim_win_set_cursor, 0, mark)
        end
    end,
})

api.nvim_create_autocmd("LspAttach", {
    callback = function(event)
        local function map(keys, func, desc)
            vim.keymap.set("n", keys, func, { buffer = event.buf, desc = desc })
        end

        local buf = vim.lsp.buf
        local diagnostic = vim.diagnostic

        local function code_action(kind)
            return function()
                buf.code_action({
                    apply = true,
                    context = { only = { kind } },
                })
            end
        end

        -- [ LSP ]
        map("gd", buf.definition, "Goto definition")
        map("gD", buf.declaration, "Goto declaration")
        map("gi", buf.implementation, "Goto implementation")
        map("<leader>rn", buf.rename, "Rename")
        map("<leader>ca", buf.code_action, "Action")
        map(
            "<leader>cc",
            vim.lsp.document_color.color_presentation,
            "Color presentation"
        )
        map(
            "<leader>cu",
            code_action("source.removeUnusedImports"),
            "Remove unused imports"
        )
        map("<leader>cs", code_action("source.sortImports"), "Sort imports")
        map(
            "<leader>co",
            code_action("source.organizeImports"),
            "Organize imports"
        )
        -- HACK: tsgo doesn't support add missing imports
        map("<leader>ci", function()
            buf.code_action({
                apply = true,
                filter = function(action)
                    return action.title:match("Add all missing imports")
                end,
            })
        end, "Add missing imports")

        -- [ Diagnostics ]
        map("<leader>e", diagnostic.open_float, "Show diagnostic")
        map("<leader>q", diagnostic.setloclist, "Show location list")
    end,
})
