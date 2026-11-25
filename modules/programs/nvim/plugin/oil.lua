vim.pack.add({ "https://github.com/stevearc/oil.nvim" })

local map = require("core.map").set

require("oil").setup({
    default_file_explorer = true,
    view_options = { show_hidden = true },

    keymaps = {
        ["<C-h>"] = "actions.parent",
        ["<C-l>"] = "actions.select",
        ["<C-r>"] = "actions.refresh",
    },
})

map("n", "<C-e>", ":Oil<CR>", "Open oil")
