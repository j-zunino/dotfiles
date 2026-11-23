local map = function(mode, keys, func, desc, opts)
    local options = vim.tbl_extend("force", {
        noremap = true,
        silent = true,
        desc = desc,
    }, opts or {})

    vim.keymap.set(mode, keys, func, options)
end

vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Editing
map("n", "<C-s>", ":update<CR>", "Save file")
map("n", "<C-q>", ":quit<CR>", "Quit file")

map("n", "Y", "yy", "Yank line")
map("n", "yA", ":%y<CR>", "Yank all")

map("v", "J", ":move '>+1<CR>gv=gv", "Move line down")
map("v", "K", ":move '<-2<CR>gv=gv", "Move line up")

map("n", "U", "<C-r>", "Redo")

map(
    "n",
    "<leader>X",
    [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]],
    "Replace word",
    { silent = false }
)

-- Buffers
map("n", "<Tab>", ":bnext<CR>", "Next buffer")
map("n", "<S-Tab>", ":bprevious<CR>", "Previous buffer")

-- Windows / Splits
map("n", "<C-j>", "<C-w>w", "Focus next window")
map("n", "<C-k>", "<C-w>W", "Focus previous window")
map("n", "<C-w>s", ":split<CR>", "Split horizontal")
map("n", "<C-w>v", ":vsplit<CR>", "Split vertical")
map("n", "<C-l>", ":vertical resize +5<CR>", "Increase split width")
map("n", "<C-h>", ":vertical resize -5<CR>", "Decrease split width")

-- Misc
map("n", "<leader>Tw", "<cmd>set wrap!<CR>", "Toggle word wrap")

map("n", "<Esc>", ":nohls<CR>", "Clear search highlight")

map("n", "Q", "<nop>", "Disable Ex mode")

map(
    "n",
    "<C-f>",
    ":silent !tmux neww $HOME/dotfiles/scripts/tmux/sessionizer<CR>",
    "Open Tmux sessionizer"
)
