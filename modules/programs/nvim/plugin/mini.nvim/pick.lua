local map = require("core.map").set
local MiniPick = require("mini.pick")
local MiniExtra = require("mini.extra")
require("silly.icons")

MiniExtra.setup()
MiniPick.setup({
    mappings = {
        move_down = "<C-j>",
        move_up = "<C-k>",
        scroll_down = "<C-d>",
        scroll_up = "<C-u>",
        delete_left = "<Nop>",
    },
    options = { content_from_bottom = true },
    window = {
        config = function()
            return {
                width = vim.o.columns,
                height = vim.o.lines,
                border = "solid",
            }
        end,
        prompt_caret = "█",
    },
})

local function show_align(buf_id, items, query, opts)
    local original = vim.fn.strdisplaywidth
    vim.fn.strdisplaywidth = string.len
    items = require("mini.align").align_strings(items, {
        justify_side = { "left", "right", "right" },
        merge_delimiter = { "", " ", "", " ", "" },
        split_pattern = "%z",
    })
    vim.fn.strdisplaywidth = original
    MiniPick.default_show(buf_id, items, query, opts)
end

MiniPick.registry.grep_live = function()
    MiniPick.builtin.grep_live({}, { source = { show = show_align } })
end

MiniPick.registry.spellsuggest = function()
    MiniExtra.pickers.spellsuggest({}, {
        options = { content_from_bottom = false },
        window = {
            config = {
                relative = "cursor",
                anchor = "NW",
                row = 1,
                col = 0,
                width = 40,
                height = 5,
            },
        },
    })
end

-- Terminal paste inside the picker replaces the query
local paste_orig = vim.paste
---@diagnostic disable-next-line: duplicate-set-field
vim.paste = function(lines, phase)
    if not MiniPick.is_picker_active() then
        return paste_orig(lines, phase)
    end
    MiniPick.set_picker_query({ table.concat(lines, " ") })
    return true
end

local function pick(key, name, desc)
    map("n", key, "<Cmd>Pick " .. name .. "<CR>", desc)
end

pick("<leader>sf", "files", "Files")
pick("<leader>sg", "grep_live", "Grep")
pick("<leader>sh", "help", "Help")
pick("<leader>sH", "hl_groups", "Highlight groups")
pick("<leader>ss", "spellsuggest", "Spellsuggest")
pick("<leader>sd", "diagnostic", "Diagnostics")
pick("<leader><leader>", "buffers", "Buffers")
pick("<leader>sl", "buf_lines", "Buffer lines")
pick("<leader>si", "icons", "Icons")
pick("<leader>sc", "colorschemes", "Colorschemes")
pick("<leader>sr", "resume", "Resume")
