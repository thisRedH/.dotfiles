-- ===== INPUT =====

hl.config({
    input = {
        kb_layout = "us",
        kb_options = "caps:escape_shifted_capslock,compose:ralt",
        numlock_by_default = true,
        sensitivity = 0.05,
        accel_profile = "flat",
    },
})

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
