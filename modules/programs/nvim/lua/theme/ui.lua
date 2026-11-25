---@param p table<string, string> palette
---@param set fun(groups: string[], opts: table)
return function(p, set)
    -- UI
    set({ "NormalFloat" }, { fg = p.base05 })
    set({ "StatusLine", "StatusLineNC" }, { fg = p.base03, bg = p.base01 })
    set({
        "SignColumn",
        "LineNrAbove",
        "LineNrBelow",
        "FloatBorder",
    }, { fg = p.base03 })
    set({ "TablineFill" }, { bg = nil })

    -- Completion
    set({ "Pmenu" }, { fg = p.base03 })
    set({ "BlinkCmpLabelMatch" }, { fg = p.base0B, bold = true })
    set(
        { "BlinkCmpMenuSelection" },
        { fg = p.base05, bg = p.base01, bold = true }
    )

    --Search
    set({ "Search" }, { fg = p.base00, bg = p.base0B, bold = true })
    set({
        "IncSearch",
        "CurSearch",
    }, { fg = p.base00, bg = p.base08, bold = true })

    -- Diagnostics
    set({ "DiagnosticSignError" }, { fg = p.base08 })
    set(
        { "DiagnosticWarn", "DiagnosticFloatingWarn", "DiagnosticSignWarn" },
        { fg = p.base0A }
    )
    set({ "DiagnosticSignOk" }, { fg = p.base0B })
    set({ "DiagnosticSignInfo" }, { fg = p.base0C })
    set({ "MiniDiffSignChange", "DiagnosticSignHint" }, { fg = p.base0D })

    for level, color in pairs({
        Error = p.base08,
        Warn = p.base0A,
        Ok = p.base0B,
        Info = p.base0C,
        Hint = p.base0D,
    }) do
        set({ "DiagnosticVirtualText" .. level }, {
            fg = color,
            bg = color,
            bg_opacity = 0.12,
        })
    end
end
