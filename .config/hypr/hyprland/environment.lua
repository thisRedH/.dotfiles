-- ===== ENVIRONMENT VARIABLES =====

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- ===== AUTOSTART =====

hl.on("hyprland.start", function()
    hl.exec_cmd("systemctl --user start hypridle") -- use service to be able to restart and see logs
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("qs -p " .. os.getenv("HOME") .. "/.config/hypr/mic-indicator") -- mute badge
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
end)

-- ===== FIXES =====

-- Dark Mode  (https://old.reddit.com/r/hyprland/comments/1h4abmt/how_do_i_apply_dark_theme/lzx4j8g/)
hl.exec_cmd("gsettings set org.gnome.desktop.interface color-scheme \"prefer-dark\"")
hl.exec_cmd("gsettings set org.gnome.desktop.interface gtk-theme \"adw-gtk3-dark\"")
hl.env("QT_QPA_PLATFORM", "wayland")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
