hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})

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

hl.window_rule({
    -- Hyprland-run windowrule
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

hl.window_rule({
    name  = "pavucontrol-float",
    match = { class = "(?i).*pavucontrol.*" },
    float = true,
    center = true,
})

for i = 1, 5 do
  hl.workspace_rule({ workspace = i, persistent = true })
end

hl.layer_rule({
    -- Frosted glass under the Quickshell island and its pills. ignore_alpha keeps the soft
    -- shadows around them out of the blur
    name         = "island-blur",
    match        = { namespace = "^island$" },

    blur         = true,
    ignore_alpha = 0.5,
})
