local M = {}

--- Sets a keymap with the config's defaults; opts overrides them.
---@param mode string|string[]
---@param keys string
---@param rhs string|function
---@param desc string
---@param opts? table
function M.set(mode, keys, rhs, desc, opts)
    vim.keymap.set(
        mode,
        keys,
        rhs,
        vim.tbl_extend("force", {
            noremap = true,
            silent = true,
            desc = desc,
        }, opts or {})
    )
end

return M
