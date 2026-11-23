local react_filetypes = { "javascriptreact", "typescriptreact" }

local function in_jsx(buf)
    local ok, parser = pcall(vim.treesitter.get_parser, buf)
    if not ok or not parser then
        return false
    end
    parser:parse(true)

    local has_node, node = pcall(vim.treesitter.get_node, { bufnr = buf })
    if not has_node or not node then
        return false
    end

    local blocked = {
        jsx_expression = true,
        jsx_attribute = true,
        jsx_opening_element = true,
        jsx_self_closing_element = true,
        jsx_closing_element = true,
        string = true,
        comment = true,
        template_string = true,
    }

    while node do
        local kind = node:type()
        if blocked[kind] then
            return false
        end
        if
            kind == "jsx_element"
            or kind == "jsx_fragment"
            or kind == "jsx_text"
        then
            return true
        end
        node = node:parent()
    end

    return false
end

local function jsx_name(prefix)
    local name = prefix:match("(%u[%w_%.]*)$")
    if not name then
        return
    end

    local start = #prefix - #name
    local has_angle = prefix:sub(start, start) == "<"
    if not has_angle and not in_jsx(0) then
        return
    end

    return start - (has_angle and 1 or 0), name
end

local function expand_tag()
    local row, col = unpack(vim.api.nvim_win_get_cursor(0))
    local from, name = jsx_name(vim.api.nvim_get_current_line():sub(1, col))
    if not from then
        return false
    end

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
    pattern = react_filetypes,
    callback = function(ev)
        vim.keymap.set("i", "/", function()
            if not expand_tag() then
                vim.api.nvim_feedkeys("/", "n", false)
            end
        end, { buffer = ev.buf, desc = "React component tag" })
    end,
})
