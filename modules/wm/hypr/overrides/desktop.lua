local host = require("lib.host")
local autostart = require("lib.autostart")

host.when("desktop", function()
    autostart.add("steam -silent")
    autostart.add("discord --start-minimized")
    autostart.add("spotify")

    hl.env("LIBVA_DRIVER_NAME", "nvidia")
    hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")

    hl.config({
        general = {
            gaps_in = 2,
            gaps_out = 8,
            allow_tearing = true,
        },
        cursor = { default_monitor = "DP-1" },
    })

    hl.window_rule({
        match = { class = "spotify" },
        workspace = "10 silent",
    })

    hl.window_rule({
        match = { class = "steam_app_2357570" },
        immediate = true,
    })

    hl.window_rule({
        match = { class = "^Minecraft\\*" },
        immediate = true,
    })

    hl.workspace_rule({
        workspace = "4",
        monitor = "HDMI-A-1",
        default = true,
    })

    hl.workspace_rule({
        workspace = "1",
        monitor = "DP-1",
        default = true,
    })
end)
