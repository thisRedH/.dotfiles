-- ===== KEYBINDINGS =====
-- Ambxst provides the defaults (launcher, clipboard, screenshot, workspaces, window
-- management, volume/brightness/media keys). See ~/.local/share/ambxst/hyprland.lua
-- or ~/.config/ambxst/binds.json. Only personal extras live here.

hl.bind("CTRL + ALT + T", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(webBrowser))
hl.bind(secondMod .. " + H + I", hl.dsp.exec_cmd(activewindowInfo))

hl.bind("Print", hl.dsp.exec_cmd("ambxst run screenshot"))

-- Named workspaces (monitor assignment in monitors.lua)
local namedWorkspaces = {
    { key = "0", workspace = "name:game" },
    { key = "9", workspace = "name:static" },
    { key = "8", workspace = "name:tv" },
}

for _, nw in ipairs(namedWorkspaces) do
    hl.bind(mainMod .. " + CTRL + " .. nw.key, hl.dsp.focus({ workspace = nw.workspace }))
    hl.bind(mainMod .. " + CTRL + SHIFT + " .. nw.key, hl.dsp.window.move({ workspace = nw.workspace }))
end

-- Mute / unmute all microphones
local toggleMics = os.getenv("HOME") .. "/.config/hypr/scripts/toggle-mics.sh"
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd(toggleMics), { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd(toggleMics), { locked = true })
