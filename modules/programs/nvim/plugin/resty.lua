vim.pack.add({
    "https://github.com/nvim-lua/plenary.nvim",
    "https://github.com/lima1909/resty.nvim",
})

local map = require("core.map").set

vim.api.nvim_create_autocmd("FileType", {
    pattern = { "http", "rest", "resty" },
    callback = function()
        vim.filetype.add({ extension = { rest = "resty" } })

        require("resty").setup({
            output = { body_pretty_print = true },
        })

        map({ "n", "v" }, "<leader>Rs", ":Resty run<CR>", "Send request")
        map("n", "<leader>Rr", ":Resty last<CR>", "Run last request")
    end,
})
