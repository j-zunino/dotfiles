vim.pack.add({ "https://github.com/nvim-mini/mini.nvim" })

local map = require("core.map").set

require("mini.bufremove").setup()
require("mini.cursorword").setup()
require("mini.diff").setup()
require("mini.extra").setup()
require("mini.pairs").setup()
require("mini.splitjoin").setup()
require("mini.surround").setup()
require("mini.tabline").setup()

-- ai
require("mini.ai").setup({ -- https://github.com/echasnovski/mini.nvim/discussions/1434#discussion-7748816
    custom_textobjects = {
        e = {
            {
                "%u[%l%d]+%f[^%l%d]",
                "%f[^%s%p][%l%d]+%f[^%l%d]",
                "^[%l%d]+%f[^%l%d]",
                "%f[^%s%p][%a%d]+%f[^%a%d]",
                "^[%a%d]+%f[^%a%d]",
            },
            "^().*()$",
        },
    },
})

-- Bufremove
map("n", "<leader>x", require("mini.bufremove").delete, "Close buffer")

-- Diff
map("n", "<leader>Td", function()
    require("mini.diff").toggle_overlay(0)
end, "Toggle diff")

-- Icons
require("mini.icons").setup({
    require("mini.icons").mock_nvim_web_devicons(),
    default = { directory = { hl = "Function" } },
})

-- Indentscope
require("mini.indentscope").setup({
    symbol = "│",
    options = { n_lines = 500 },
    draw = {
        animation = require("mini.indentscope").gen_animation.none(),
        predicate = function(scope)
            return scope.border.indent > 1
        end,
    },
})

-- Typst $ auto pair
vim.api.nvim_create_autocmd("FileType", {
    pattern = "typst",
    callback = function(args)
        MiniPairs.map_buf(args.buf, "i", "$", {
            action = "closeopen",
            pair = "$$",
            neigh_pattern = "^[^\\]",
        })
    end,
})
