local map = require("core.map").set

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

-- Watch Typst and open the PDF in Zathura
api.nvim_create_autocmd("FileType", {
    pattern = "typst",
    callback = function()
        map("n", "<leader>Tt", function()
            local file = vim.fn.expand("%:p")
            local pdf = vim.fn.expand("%:p:r") .. ".pdf"

            vim.fn.jobstart({ "typst", "watch", file }, { detach = true })

            vim.defer_fn(function()
                vim.fn.jobstart({ "zathura", pdf }, { detach = true })
            end, 500)
        end, "Watch Typst and open Zathura", { buffer = true })
    end,
})

-- mini.hipatterns hex colors when the LSP can't provide them
local function sync_hex_color(bufnr)
    local hipatterns = require("mini.hipatterns")
    local has_lsp_colors = #vim.lsp.get_clients({
        bufnr = bufnr,
        method = "textDocument/documentColor",
    }) > 0

    vim.b[bufnr].minihipatterns_config = not has_lsp_colors
            and {
                highlighters = {
                    hex_color = hipatterns.gen_highlighter.hex_color(),
                },
            }
        or nil

    -- Re-enable so the new buffer config is picked up
    hipatterns.disable(bufnr)
    hipatterns.enable(bufnr)
end

api.nvim_create_autocmd("LspAttach", {
    callback = function(event)
        sync_hex_color(event.buf)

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
        map(
            "n",
            "gd",
            buf.definition,
            "Goto definition",
            { buffer = event.buf }
        )
        map(
            "n",
            "gD",
            buf.declaration,
            "Goto declaration",
            { buffer = event.buf }
        )
        map(
            "n",
            "gi",
            buf.implementation,
            "Goto implementation",
            { buffer = event.buf }
        )
        map("n", "<leader>rn", buf.rename, "Rename", { buffer = event.buf })
        map(
            "n",
            "<leader>ca",
            buf.code_action,
            "Action",
            { buffer = event.buf }
        )
        map(
            "n",
            "<leader>cc",
            vim.lsp.document_color.color_presentation,
            "Color presentation",
            { buffer = event.buf }
        )
        map(
            "n",
            "<leader>cu",
            code_action("source.removeUnusedImports"),
            "Remove unused imports",
            { buffer = event.buf }
        )
        map(
            "n",
            "<leader>cs",
            code_action("source.sortImports"),
            "Sort imports",
            { buffer = event.buf }
        )
        map(
            "n",
            "<leader>co",
            code_action("source.organizeImports"),
            "Organize imports",
            { buffer = event.buf }
        )
        -- HACK: tsgo doesn't support add missing imports
        map("n", "<leader>ci", function()
            buf.code_action({
                apply = true,
                filter = function(action)
                    return action.title:match("Add all missing imports")
                end,
            })
        end, "Add missing imports", { buffer = event.buf })

        -- [ Diagnostics ]
        map(
            "n",
            "<leader>e",
            diagnostic.open_float,
            "Show diagnostic",
            { buffer = event.buf }
        )
        map(
            "n",
            "<leader>q",
            diagnostic.setloclist,
            "Show location list",
            { buffer = event.buf }
        )
    end,
})
