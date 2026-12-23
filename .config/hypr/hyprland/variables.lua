-- ===== PROGRAM VARIABLES =====
-- Globals (no `local`) so other conf/*.lua files can reference them.

terminal = "kitty"
webBrowser = "zen-browser --new-window"
fileManager = "nautilus"
clipGui = "kitty --class clipGui -e 'clipse'"
drun = "rofi -show drun"
screenshotSel = "hyprctl clients -j | jq -r '.[] | \"\\(.at[0]),\\(.at[1]) \\(.size[0])x\\(.size[1])\"' | slurp | grim -t png -l 9 -g -"
prtScn = "grim -t png -l 9 -c"

-- Get activewindow in JSON
-- open kitty terminal without confirm on close
-- remove cursor
-- display JSON using jq or cat
-- keep terminal open until keepress
activewindowInfo = [[
CMD_OUT=$(hyprctl activewindow -j) \
    kitty --class activewindowInfo --override confirm_os_window_close=0 -e bash -c '\
        printf "\e[?25l" && \
        printf "%s\n" "$CMD_OUT" | if command -v jq >/dev/null; then jq; else cat; fi; \
        read -n1 \
    '
]]

mainMod = "SUPER"
secondMod = "ALT"
