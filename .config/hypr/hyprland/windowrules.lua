-- ===== WINDOWS AND WORKSPACES =====

-- Ignore maximize requests from apps. You'll probably like this.
hl.window_rule({ match = { class = ".*" }, suppress_event = "maximize" })

-- Fix some dragging issues with XWayland
hl.window_rule({
    match = { class = "^$", title = "^$", xwayland = true, float = true, fullscreen = false, pin = false },
    no_focus = true,
})

-- debugCenterWindow
hl.window_rule({
    match = { tag = "debugCenterWindow" },
    float = true,
    center = true,
    size = { "monitor_w*0.6", "monitor_h*0.85" },
})


-- Picture in Picture
local pipTitle = ".*([Pp]icture.in.[Pp]icture).*"
hl.window_rule({
    match = { initial_title = pipTitle },
    float = true,
    no_anim = true,
    size = { "monitor_w*0.32", "monitor_h*0.32" },
    move = { "monitor_w-(window_w-20)", "20" },
    fullscreen_state = "1 1",
})

-- Discord & Tidal
--hl.window_rule({ match = { class = "^(vesktop|tidal-hifi)$" }, workspace = "name:static" })

-- activewindowInfo
hl.window_rule({ match = { class = "activewindowInfo" }, tag = "+debugCenterWindow" })
