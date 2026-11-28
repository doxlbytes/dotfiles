--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)


-- Browser popups like save, etc. should usually be floating
floatingXdgPortal = hl.window_rule({
    name  = "xdg-desktop-portal-gtk",
    match = { class = "xdg-desktop-portal-gtk" },

    float = true,
    center = true,
    size  = "480 520",
})

hl.window_rule({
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

-- Floating window for spe apps
hl.window_rule({
    name = "Blueman",
    match = {
        class = "^blueman-manager$",
    },

    float = true,
    center = true,
    size = "480 520",
    pin = true
})

hl.window_rule({
    name = "Pavucontrol",
    match = {
        class = "^org.pulseaudio.pavucontrol$",
    },

    float = true,
    center = true,
    size = "480 520",
    pin = true
})

hl.window_rule({
    name = "QS power menu",
    match = {
        class = "^org.quickshell$",
    },

    float = true,
    center = true,
    size = "480 520",
    pin = true
})

hl.window_rule({
    name = "Network Manager",
    match = {
        class = "^nm-connection-editor$",
    },

    float = true,
    center = true,
    size = "480 520",
    pin = true
})

-- Hyprland-run windowrule
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

-- Layer rule
hl.layer_rule({
    name = "notification-animation",
    match = {namespace = "swaync-control-center"},
    animation = "slide right"
})

hl.layer_rule({
    name = "rofi-animation",
    match = {namespace = "rofi"},
    animation = "slide bottom"
})
