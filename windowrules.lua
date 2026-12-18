--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Example window rules that are useful

local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

hl.layer_rule({
	name = "rofi-popup",
	match = { namespace = "rofi"},
	animation = "slide bottom",
	dim_around = true
})

hl.layer_rule({
	name = "notification-dropdown",
	match = { namespace = "swaync-control-center" },
	animation = "slide top"
})


-- Waybar TUI windows

hl.window_rule({
    name = "waybar-wifi",
    match = {
        class = "^waybar-wifi$",
    },

    float = true,
    center = true,

    size = "800 500",

    rounding = 12,
    border_size = 2,

    opacity = "0.96 0.96",

    no_shadow = false,
    no_anim = false,
})

hl.window_rule({
    name = "waybar-bluetooth",
    match = {
        class = "^waybar-bluetooth$",
    },

    float = true,
    center = true,

    size = "800 500",

    rounding = 12,
    border_size = 2,

    opacity = "0.96 0.96",

    no_shadow = false,
    no_anim = false,
})

hl.window_rule({
    name = "waybar-audio",
    match = {
        class = "^waybar-audio$",
    },

    float = true,
    center = true,

    size = "900 600",

    rounding = 12,
    border_size = 2,

    opacity = "0.96 0.96",

    no_shadow = false,
    no_anim = false,
})

hl.window_rule({
    name = "waybar-timezone",
    match = {
        class = "^waybar-timezone$",
    },

    float = true,
    center = true,

    size = "700 600",

    rounding = 12,
    border_size = 2,

    opacity = "0.96 0.96",

    no_shadow = false,
    no_anim = false,
})

hl.window_rule({
    name = "waybar-power",
    match = {
        class = "^waybar-power$",
    },

    float = true,
    center = true,

    size = "500 450",

    rounding = 12,
    border_size = 2,

    opacity = "0.96 0.96",

    no_shadow = false,
    no_anim = false,
})
