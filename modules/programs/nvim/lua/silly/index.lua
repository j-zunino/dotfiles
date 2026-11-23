local ns = vim.api.nvim_create_namespace("SillySearchIndex")

local function update()
    vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)

    if vim.fn.mode() ~= "n" or not vim.o.hlsearch or vim.v.hlsearch == 0 then
        return
    end

    -- exact_match is 1 only when the cursor is on a match (nil if there's no pattern)
    local count = vim.fn.searchcount({ maxcount = 0 })
    if count.exact_match ~= 1 then
        return
    end

    vim.api.nvim_buf_set_extmark(0, ns, vim.fn.line(".") - 1, 0, {
        virt_text = {
            {
                ("[%d/%d]"):format(count.current, count.total),
                "DiagnosticVirtualTextInfo",
            },
        },
        virt_text_pos = "eol",
    })
end

local group = vim.api.nvim_create_augroup("SillySearchIndex", { clear = true })

vim.api.nvim_create_autocmd({ "CursorMoved", "ModeChanged" }, {
    group = group,
    callback = vim.schedule_wrap(update),
})

vim.api.nvim_create_autocmd("BufLeave", {
    group = group,
    callback = function(ev)
        vim.api.nvim_buf_clear_namespace(ev.buf, ns, 0, -1)
    end,
})
