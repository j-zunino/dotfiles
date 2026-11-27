-- General
vim.o.wrap = false
vim.o.linebreak = true
vim.o.scrolloff = 8
vim.o.sidescrolloff = 24
vim.o.pumheight = 15
vim.o.undofile = true
vim.o.swapfile = false
vim.o.splitbelow = true
vim.o.splitright = true
vim.o.clipboard = "unnamedplus"
vim.g.clipboard = {
    name = "OSC 52 + wl-clipboard",
    copy = {
        ["+"] = require("vim.ui.clipboard.osc52").copy("+"),
        ["*"] = require("vim.ui.clipboard.osc52").copy("*"),
    },
    paste = {
        ["+"] = "wl-paste --no-newline",
        ["*"] = "wl-paste --no-newline --primary",
    },
}

-- UI
vim.o.number = true
vim.o.relativenumber = true
vim.o.cursorline = true
vim.o.list = true
vim.o.colorcolumn = "80"
vim.o.signcolumn = "yes"
vim.o.winborder = "single"
vim.o.guicursor = "a:block"
vim.o.statusline = " %f %r %= %l:%c - %{v:lua.custom_file_icon()} "

-- Search
vim.o.ignorecase = true
vim.o.smartcase = true

-- Indent
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.softtabstop = -1
vim.o.expandtab = true
vim.o.breakindent = true

-- Fold
vim.o.foldmethod = "expr"
vim.o.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.o.foldlevel = 99

-- Misc
function _G.custom_file_icon()
    if vim.b._file_icon then
        return vim.b._file_icon
    end

    local ok, mini_icons = pcall(require, "mini.icons")
    if not ok then
        return ""
    end

    local icon = mini_icons.get("file", vim.fn.expand("%:t"))
    if not icon then
        vim.b._file_icon = ""
        return ""
    end

    vim.b._file_icon = icon .. " "
    return vim.b._file_icon
end
