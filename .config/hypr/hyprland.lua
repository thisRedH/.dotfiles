-- Hyprland config by thisRedH
-- https://github.com/thisRedH/.dotfiles

-- ===== PROGRAM VARIABLES =====

local terminal = "kitty"
local webBrowser = "zen-browser --new-window"
local fileManager = "nautilus"
local clipGui = "kitty --class clipGui -e 'clipse'"
local drun = "rofi -show drun"
local screenshotSel = "hyprctl clients -j | jq -r '.[] | \"\\(.at[0]),\\(.at[1]) \\(.size[0])x\\(.size[1])\"' | slurp | grim -t png -l 9 -g -"
local prtScn = "grim -t png -l 9 -c"

-- Get activewindow in JSON
-- open kitty terminal without confirm on close
-- remove cursor
-- display JSON using jq or cat
-- keep terminal open until keepress
local activewindowInfo = [[
CMD_OUT=$(hyprctl activewindow -j) \
    kitty --class activewindowInfo --override confirm_os_window_close=0 -e bash -c '\
        printf "\e[?25l" && \
        printf "%s\n" "$CMD_OUT" | if command -v jq >/dev/null; then jq; else cat; fi; \
        read -n1 \
    '
]]

local mainMod = "SUPER"
local secondMod = "ALT"

-- ===== ENVIRONMENT VARIABLES =====

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- ===== AUTOSTART =====

hl.on("hyprland.start", function()
    hl.exec_cmd("systemctl --user start hypridle") -- use service to be able to restart and see logs
    hl.exec_cmd("systemctl --user start hyprpaper") -- use service to be able to restart and see logs
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("clipse -listen")
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("waybar")
end)

-- ===== FIXES =====

-- Dark Mode  (https://old.reddit.com/r/hyprland/comments/1h4abmt/how_do_i_apply_dark_theme/lzx4j8g/)
hl.exec_cmd("gsettings set org.gnome.desktop.interface color-scheme \"prefer-dark\"")
hl.exec_cmd("gsettings set org.gnome.desktop.interface gtk-theme \"adw-gtk3-dark\"")
hl.env("QT_QPA_PLATFORM", "wayland")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")

-- ===== MONITORS =====

hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })

-- Wall TV  (55" 3840x2160@60)
hl.monitor({
    output = "desc:GRU GRUNDIG TV 0x00000001",
    mode = "1920x1080@60", -- Issue with 3840x2160@60 due to HDMI cable (would need chroma subsampling)
    position = "auto",
    scale = 1,
})

-- Right vertical monitor  (24" 1080x1920@100)
hl.monitor({
    output = "desc:Microstep MSI MP245 PC1M035401366",
    mode = "1920x1080@100",
    position = "auto-right",
    scale = 1,
    transform = 3,
})

-- Left vertical monitor  (24" 1080x1920@100)
hl.monitor({
    output = "desc:Microstep MSI MP245 PC1M035401376",
    mode = "1920x1080@100",
    position = "auto-left",
    scale = 1,
    transform = 1,
})

-- Middle ultrawide monitor  (34" 3440x1440@165)
hl.monitor({
    output = "desc:Huawei Technologies Co. Inc. ZQE-CBA 0xC080F622",
    mode = "3440x1440@165",
    position = "0x0",
    scale = 1,
    cm = "dcip3",
})

-- ===== WORKSPACE =====

hl.workspace_rule({ workspace = "0", monitor = "desc:GRU GRUNDIG TV 0x00000001", default = true })
hl.workspace_rule({ workspace = "name:tv", monitor = "desc:GRU GRUNDIG TV 0x00000001", default = true })

hl.workspace_rule({ workspace = "7", monitor = "desc:Microstep MSI MP245 PC1M035401366", default = true })
hl.workspace_rule({ workspace = "8", monitor = "desc:Microstep MSI MP245 PC1M035401366" })
hl.workspace_rule({ workspace = "9", monitor = "desc:Microstep MSI MP245 PC1M035401366" })
hl.workspace_rule({ workspace = "name:static", monitor = "desc:Microstep MSI MP245 PC1M035401366" }) -- discord, tidal, ...

hl.workspace_rule({ workspace = "4", monitor = "desc:Microstep MSI MP245 PC1M035401376", default = true })
hl.workspace_rule({ workspace = "5", monitor = "desc:Microstep MSI MP245 PC1M035401376" })
hl.workspace_rule({ workspace = "6", monitor = "desc:Microstep MSI MP245 PC1M035401376" })

hl.workspace_rule({ workspace = "1", monitor = "desc:Huawei Technologies Co. Inc. ZQE-CBA 0xC080F622", default = true })
hl.workspace_rule({ workspace = "2", monitor = "desc:Huawei Technologies Co. Inc. ZQE-CBA 0xC080F622" })
hl.workspace_rule({ workspace = "3", monitor = "desc:Huawei Technologies Co. Inc. ZQE-CBA 0xC080F622" })
hl.workspace_rule({ workspace = "name:game", monitor = "desc:Huawei Technologies Co. Inc. ZQE-CBA 0xC080F622" })

-- ===== LOOK AND FEEL =====

hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 20,

        border_size = 2,

        ["col.active_border"] = { colors = { "rgba(ffffffaa)", "rgba(a0a0a0aa)" }, angle = 90 },
        ["col.inactive_border"] = { colors = { "rgba(0f0f0faa)", "rgba(484848aa)" }, angle = 90 },

        resize_on_border = false,

        allow_tearing = false,

        layout = "dwindle",
    },
})

hl.config({
    decoration = {
        rounding = 6,
        rounding_power = 2,

        active_opacity = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled = true,
            range = 4,
            render_power = 3,
            color = "rgba(1a1a1aee)",
        },

        blur = {
            enabled = true,
            -- 2, 2 same as 5, 1 but with less artifacts
            size = 2,
            passes = 2,

            vibrancy = 0.1696,
        },
    },
})

hl.config({
    animations = {
        enabled = true,
    },
})

-- Default curves, see https://wiki.hypr.land/Configuring/Animations/#curves
--        NAME,           X0,   Y0,   X1,   Y1
hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })
hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })

-- Default animations, see https://wiki.hypr.land/Configuring/Animations/
--           NAME,          ONOFF, SPEED, CURVE,        [STYLE]
hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "linear" })
hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows", enabled = true, speed = 4.79, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1, bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.49, bezier = "linear", style = "popin 87%" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn", enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "quick" })

hl.config({
    dwindle = {
        preserve_split = true, -- You probably want this
    },
})

hl.config({
    master = {
        new_status = "master",
    },
})

hl.config({
    misc = {
        force_default_wallpaper = -1, -- Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo = false, -- If true disables the random hyprland logo / anime girl background. :(
        middle_click_paste = false,
        mouse_move_enables_dpms = true,
        key_press_enables_dpms = true,
    },
})

-- ===== INPUT =====

hl.config({
    input = {
        kb_layout = "us",
        kb_options = "caps:escape_shifted_capslock,compose:ralt",
        numlock_by_default = true,
        follow_mouse = 1,
        sensitivity = 0.05,
        accel_profile = "flat",
    },
})

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

-- ===== KEYBINDINGS =====

hl.bind(secondMod .. " + H + I", hl.dsp.exec_cmd(activewindowInfo))

hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen" }))

hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(webBrowser))
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd(clipGui))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(drun))

hl.bind(mainMod .. " + M", hl.dsp.exit())
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + space", hl.dsp.window.float())

hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "l" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "r" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "u" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "d" }))
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "l" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "r" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "u" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "d" }))

hl.bind(mainMod .. " + P", hl.dsp.window.pseudo()) -- dwindle

-- Move active window to a workspace with mainMod + SHIFT + [0-9]
hl.bind(mainMod .. " + SHIFT + 0", hl.dsp.window.move({ workspace = 0 }))
hl.bind(mainMod .. " + SHIFT + 1", hl.dsp.window.move({ workspace = 1 }))
hl.bind(mainMod .. " + SHIFT + 2", hl.dsp.window.move({ workspace = 2 }))
hl.bind(mainMod .. " + SHIFT + 3", hl.dsp.window.move({ workspace = 3 }))
hl.bind(mainMod .. " + SHIFT + 4", hl.dsp.window.move({ workspace = 4 }))
hl.bind(mainMod .. " + SHIFT + 5", hl.dsp.window.move({ workspace = 5 }))
hl.bind(mainMod .. " + SHIFT + 6", hl.dsp.window.move({ workspace = 6 }))
hl.bind(mainMod .. " + SHIFT + 7", hl.dsp.window.move({ workspace = 7 }))
hl.bind(mainMod .. " + SHIFT + 8", hl.dsp.window.move({ workspace = 8 }))
hl.bind(mainMod .. " + SHIFT + 9", hl.dsp.window.move({ workspace = 9 }))

-- Move active window to a workspace with mainMod + secondMod + SHIFT + [0-9]
hl.bind(mainMod .. " + " .. secondMod .. " + SHIFT + 0", hl.dsp.window.move({ workspace = "name:game" }))
hl.bind(mainMod .. " + " .. secondMod .. " + SHIFT + 9", hl.dsp.window.move({ workspace = "name:static" }))
hl.bind(mainMod .. " + " .. secondMod .. " + SHIFT + 8", hl.dsp.window.move({ workspace = "name:tv" }))

-- Switch workspaces with mainMod + [0-9]
hl.bind(mainMod .. " + 0", hl.dsp.focus({ workspace = 0 }))
hl.bind(mainMod .. " + 1", hl.dsp.focus({ workspace = 1 }))
hl.bind(mainMod .. " + 2", hl.dsp.focus({ workspace = 2 }))
hl.bind(mainMod .. " + 3", hl.dsp.focus({ workspace = 3 }))
hl.bind(mainMod .. " + 4", hl.dsp.focus({ workspace = 4 }))
hl.bind(mainMod .. " + 5", hl.dsp.focus({ workspace = 5 }))
hl.bind(mainMod .. " + 6", hl.dsp.focus({ workspace = 6 }))
hl.bind(mainMod .. " + 7", hl.dsp.focus({ workspace = 7 }))
hl.bind(mainMod .. " + 8", hl.dsp.focus({ workspace = 8 }))
hl.bind(mainMod .. " + 9", hl.dsp.focus({ workspace = 9 }))

-- Switch named workspaces with mainMod + secondMod + [0-9]
hl.bind(mainMod .. " + " .. secondMod .. " + 0", hl.dsp.focus({ workspace = "name:game" }))
hl.bind(mainMod .. " + " .. secondMod .. " + 9", hl.dsp.focus({ workspace = "name:static" }))
hl.bind(mainMod .. " + " .. secondMod .. " + 8", hl.dsp.focus({ workspace = "name:tv" }))

-- Special workspaces (scratchpad)
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("sp01"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:sp01" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { repeating = true, locked = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { repeating = true, locked = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { repeating = true, locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { repeating = true, locked = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { repeating = true, locked = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { repeating = true, locked = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

hl.bind("Print", hl.dsp.exec_cmd(prtScn)) -- Screenshot all monitors
hl.bind("SHIFT + Print", hl.dsp.exec_cmd(screenshotSel)) -- Screenshot a selection

-- ===== WINDOWS AND WORKSPACES =====

-- Ignore maximize requests from apps. You'll probably like this.
hl.window_rule({ match = { class = ".*" }, suppress_event = "maximize" })

-- Fix some dragging issues with XWayland
hl.window_rule({
    match = { class = "^$", title = "^$", xwayland = true, float = true, fullscreen = false, pin = false },
    no_focus = true,
})

-- debugCenterWindow
hl.window_rule({ match = { tag = "debugCenterWindow" }, float = true })
hl.window_rule({ match = { tag = "debugCenterWindow" }, center = true })
hl.window_rule({ match = { tag = "debugCenterWindow" }, size = { "monitor_w*0.6", "monitor_h*0.85" } })

-- clipGui
hl.window_rule({ match = { class = "clipGui" }, float = true })
hl.window_rule({ match = { class = "clipGui" }, no_screen_share = true })
-- hl.window_rule({ match = { class = "clipGui" }, move = {"50%-(window_w/2)", "50%-(window_h/2)"} })
-- hl.window_rule({ match = { class = "clipGui" }, move = {"cursor_x-(window_w*0.5)", "cursor_y-(window_h*0.5)"} })
hl.window_rule({ match = { class = "clipGui" }, move = { "cursor_x", "cursor_y" } })
hl.window_rule({ match = { class = "clipGui" }, opacity = "0.75" })
hl.window_rule({ match = { class = "clipGui" }, size = { 622, 652 } })
hl.window_rule({ match = { class = "clipGui" }, stay_focused = true })

-- Picture in Picture
hl.window_rule({ match = { initial_title = ".*([Pp]icture.in.[Pp]icture).*" }, float = true })
hl.window_rule({ match = { initial_title = ".*([Pp]icture.in.[Pp]icture).*" }, no_anim = true })
hl.window_rule({ match = { initial_title = ".*([Pp]icture.in.[Pp]icture).*" }, size = { "monitor_w*0.32", "monitor_h*0.32" } })
hl.window_rule({ match = { initial_title = ".*([Pp]icture.in.[Pp]icture).*" }, move = { "monitor_w-(window_w-20)", "20" } })
hl.window_rule({ match = { initial_title = ".*([Pp]icture.in.[Pp]icture).*" }, fullscreen_state = "1 1" })

-- Discord
hl.window_rule({ match = { class = "vesktop" }, workspace = "name:static" })

-- Tidal
hl.window_rule({ match = { class = "tidal-hifi" }, workspace = "name:static" })

-- activewindowInfo
hl.window_rule({ match = { class = "activewindowInfo" }, tag = "+debugCenterWindow" })
