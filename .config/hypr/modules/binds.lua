---------------------
---- MY PROGRAMS ----
---------------------

-- Set programs that you use
local terminal = "kitty"
local fileManager = "dolphin"
local menu = "rofi -show drun"
local browser = "zen-browser"

-- Shortcuts
local function run(cmd, window_rules)
	return hl.dsp.exec_cmd(cmd,window_rules)
end

---------------------
---- KEYBINDINGS ----
---------------------

-- Main programs
hl.bind("SUPER + return", run(terminal))
hl.bind("SUPER + E", run(fileManager))
hl.bind("ALT + SPACE", run(menu))
hl.bind("SUPER + B", run(browser))
hl.bind("SUPER + R", run("~/.config/waybar/scripts/launch.sh"))


-- misc binds
hl.bind("SUPER + U",           hl.dsp.window.pin()) 
hl.bind("SUPER + W", hl.dsp.window.close())
-- closeWindowBind:set_enabled(false)
hl.bind("SUPER + M", run("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind("PRINT", run("flameshot gui"))
hl.bind("SUPER + T", hl.dsp.window.float({ action = "toggle" }))
hl.bind("SUPER + P", hl.dsp.window.pseudo())
hl.bind("SUPER + J", hl.dsp.layout("togglesplit"))    -- dwindle only
hl.bind("SUPER + F", hl.dsp.window.fullscreen({action = "toggle"}))
hl.bind("ALT + TAB", hl.dsp.window.cycle_next())
hl.bind("CTRL + ALT + TAB", hl.dsp.window.cycle_next({ prev = true }))

-- Move focus with mainMod + arrow keys
hl.bind("SUPER + left",  hl.dsp.focus({ direction = "left" }))
hl.bind("SUPER + right", hl.dsp.focus({ direction = "right" }))
hl.bind("SUPER + up",    hl.dsp.focus({ direction = "up" }))
hl.bind("SUPER + down",  hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind("SUPER + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind("SUPER + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

-- Example special workspace (scratchpad)
hl.bind("SUPER + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind("SUPER + CTRL + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind("SUPER + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind("SUPER + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })


-- Multimedia keybinds
-- Laptop LCD brightness keys 
hl.bind("XF86MonBrightnessDown", run("brightnessctl set 5%-"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp", run("brightnessctl set +5%"), { locked = true, repeating = true })
-- Volume Up
hl.bind(
    "XF86AudioRaiseVolume",
    run("bash -c 'vol=$(pactl get-sink-volume @DEFAULT_SINK@ | grep -o \"[0-9]*%\" | head -1 | tr -d \"%\"); [ $vol -lt 100 ] && pactl set-sink-volume @DEFAULT_SINK@ $((vol+5))% || pactl set-sink-volume @DEFAULT_SINK@ 150%'"),
    { locked = true, repeating = true }
)

-- Volume Down
hl.bind(
    "XF86AudioLowerVolume",
    run("pactl set-sink-volume @DEFAULT_SINK@ -5%"),
    { locked = true, repeating = true }
)

-- Mute
hl.bind(
    "XF86AudioMute",
    run("pactl set-sink-mute @DEFAULT_SINK@ toggle"),
    { locked = true }
)

-- Mic Mute
hl.bind(
    "XF86AudioMicMute",
    run("pactl set-source-mute @DEFAULT_SOURCE@ toggle"),
    { locked = true }
)



--------
--workspace switcher
-------
local fallback_workspace = nil

local function get_used_workspaces()
    local used = {}

    for _, ws in pairs(hl.get_workspaces()) do
        if not ws.special then
            local windows = hl.get_workspace_windows(ws)

            if windows and #windows > 0 then
                table.insert(used, ws)
            end
        end
    end

    table.sort(used, function(a, b)
        return a.id < b.id
    end)

    return used
end

local function cycle_used_workspace(direction)
    local active = hl.get_active_workspace()

    if not active then
        return
    end

    local used = get_used_workspaces()

    if #used == 0 then
        return
    end

    -- Only one workspace currently has windows.
    if #used == 1 then
        local only = used[1]

        -- We're on the only used workspace.
        -- Go to a temporary empty workspace.
        if active.id == only.id then
            local target = only.id + direction

            if target < 1 then
                target = 1
            end

            fallback_workspace = only.id

            hl.dispatch(
                hl.dsp.focus({
                    workspace = target
                })
            )

            return
        end

        -- We're on the temporary workspace.
        -- Go back to the workspace we came from.
        if fallback_workspace ~= nil then
            local target = fallback_workspace
            fallback_workspace = nil

            hl.dispatch(
                hl.dsp.focus({
                    workspace = target
                })
            )

            return
        end
    end

    -- We have multiple used workspaces.
    fallback_workspace = nil

    local current_index = nil

    for i, ws in ipairs(used) do
        if ws.id == active.id then
            current_index = i
            break
        end
    end

    -- Currently on an unused workspace.
    if not current_index then
        if direction > 0 then
            hl.dispatch(
                hl.dsp.focus({
                    workspace = used[1]
                })
            )
        else
            hl.dispatch(
                hl.dsp.focus({
                    workspace = used[#used]
                })
            )
        end

        return
    end

    local target_index = current_index + direction

    if target_index > #used then
        target_index = 1
    elseif target_index < 1 then
        target_index = #used
    end

    hl.dispatch(
        hl.dsp.focus({
            workspace = used[target_index]
        })
    )
end


-- Super + Tab = next used workspace
hl.bind("SUPER + TAB", function()
    cycle_used_workspace(1)
end)

-- Super + Ctrl + Tab = previous used workspace
hl.bind("SUPER + SHIFT + TAB", function()
    cycle_used_workspace(-1)
end)
