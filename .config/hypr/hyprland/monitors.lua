-- ===== MONITORS & WORKSPACES =====

hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })

local monitors = {
    -- Wall TV  (55" 3840x2160@60)
    {
        output = "desc:GRU GRUNDIG TV 0x00000001",
        mode = "1920x1080@60", -- Issue with 3840x2160@60 due to HDMI cable (would need chroma subsampling)
        position = "auto",
        scale = 1,
        workspaces = {
            { workspace = "10", default = true },
            { workspace = "name:tv", default = true },
        },
    },

    -- Right vertical monitor  (24" 1080x1920@100)
    {
        output = "desc:Microstep MSI MP245 PC1M035401366",
        mode = "1920x1080@100",
        position = "auto-right",
        scale = 1,
        transform = 3,
        workspaces = {
            { workspace = "7", default = true },
            { workspace = "8" },
            { workspace = "9" },
            { workspace = "name:static" }, -- discord, tidal, ...
        },
    },

    -- Left vertical monitor  (24" 1080x1920@100)
    {
        output = "desc:Microstep MSI MP245 PC1M035401376",
        mode = "1920x1080@100",
        position = "auto-left",
        scale = 1,
        transform = 1,
        workspaces = {
            { workspace = "4", default = true },
            { workspace = "5" },
            { workspace = "6" },
        },
    },

    -- Middle ultrawide monitor  (34" 3440x1440@165)
    {
        output = "desc:Huawei Technologies Co. Inc. ZQE-CBA 0xC080F622",
        mode = "3440x1440@165",
        position = "0x0",
        scale = 1,
        cm = "dcip3",
        workspaces = {
            { workspace = "1", default = true },
            { workspace = "2" },
            { workspace = "3" },
            { workspace = "name:game" },
        },
    },
}

for _, mon in ipairs(monitors) do
    hl.monitor({
        output = mon.output,
        mode = mon.mode,
        position = mon.position,
        scale = mon.scale,
        transform = mon.transform,
        cm = mon.cm,
    })

    for _, ws in ipairs(mon.workspaces) do
        hl.workspace_rule({ workspace = ws.workspace, monitor = mon.output, default = ws.default })
    end
end
