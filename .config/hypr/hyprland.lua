-- Hyprland config by thisRedH
-- https://github.com/thisRedH/.dotfiles

require("hyprland.variables")
require("hyprland.environment")
require("hyprland.monitors")
require("hyprland.input")
require("hyprland.keybindings")
require("hyprland.windowrules")
require("hyprland.look")

-- Ambxst
loadfile(os.getenv("HOME") .. "/.local/share/ambxst/hyprland.lua")()

-- OVERRIDES
-- Down here you can write or source anything that you want to override from Ambxst's settings.

