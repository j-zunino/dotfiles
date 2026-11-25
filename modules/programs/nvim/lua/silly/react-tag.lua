local map = require("core.map").set

local jsx_context = {
    jsx_element = true,
    jsx_fragment = true,
    jsx_text = true,
    jsx_expression = false,
    jsx_attribute = false,
    jsx_opening_element = false,
    jsx_self_closing_element = false,
    jsx_closing_element = false,
    string = false,
    template_string = false,
    comment = false,
}

local function in_jsx_children()
    local parser = vim.treesitter.get_parser(0, nil, { error = false })
    if not parser then
        return false
    end
    parser:parse(true)

    local node = vim.treesitter.get_node()
    while node do
        local result = jsx_context[node:type()]
        if result ~= nil then
            return result
        end
        node = node:parent()
    end
    return false
end

local function expand_tag()
    local row, col = unpack(vim.api.nvim_win_get_cursor(0))
    local before = vim.api.nvim_get_current_line():sub(1, col)

    local angle, name = before:match("(<?)(%u[%w_.]*)$")
    if not name or (angle == "" and not in_jsx_children()) then
        return false
    end

    local from = col - #name - #angle
    vim.api.nvim_buf_set_text(
        0,
        row - 1,
        from,
        row - 1,
        col,
        { "<" .. name .. " />" }
    )
    vim.api.nvim_win_set_cursor(0, { row, from + #name + 1 })
    return true
end

vim.api.nvim_create_autocmd("FileType", {
    pattern = { "javascriptreact", "typescriptreact" },
    callback = function(ev)
        map("i", "/", function()
            if not expand_tag() then
                vim.api.nvim_feedkeys("/", "n", false)
            end
        end, "React component tag", { buffer = ev.buf })
    end,
})
