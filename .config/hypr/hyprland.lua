hl.monitor({
    output   = "eDP-1",
    mode     = "1920x1080@165",
    position = "0x0",
    scale    = "1.0",
})

-- Programs
local terminal    = "kitty"
local fileManager = "hyprfm"
local menu = "tofi-drun --drun-launch=true"
local browser = "brave"

-- Autostart
hl.on("hyprland.start", function () 
    hl.exec_cmd("waybar & hyprpaper")
    hl.exec_cmd("brave", { workspace = "1 silent"})
    hl.exec_cmd("obsidian", { workspace = "special:magic silent"})
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
end)

-- Cursors
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME","ArcMidnight-cursors")

        hl.config({
            general = {
                gaps_in  = 0,
                gaps_out = 0,

                border_size = 0,
                    resize_on_border = false,
                    allow_tearing = true,
                    layout = "dwindle",
                },

                decoration = {

                    -- Rounding
                    rounding       = false,
                    rounding_power = 1,

                    -- Transparency
                    active_opacity   = 1.00,
                    inactive_opacity = 0.95,

                    -- Shadow
                    shadow = {
                        enabled      = false,
                        range        = 30,
                        render_power = 3,
                        color        = 0xee1a1a1a,
                    },
                    -- Blur
                    blur = {
                        enabled   = false,
                        size      = 2,
                        passes    = 4,
                        vibrancy  = 1,
                        special   = true,
                    },
                },

                -- Animations
                animations = {
                    enabled = false,
                },
            })

                    hl.config({
                        dwindle = {
                            preserve_split = true, -- You probably want this
                            force_split = 0,
                            split_bias = 1,
                        },
                    })

                    hl.config({
                        master = {
                            new_status = "master",
                        },
                    })

                    hl.config({
                        scrolling = {
                        },
                    })

                    hl.config({
                        misc = {
                            force_default_wallpaper = -0,    -- Set to 0 or 1 to disable the anime mascot wallpapers
                            vrr = 1,
                            disable_hyprland_logo   = true, -- If true disables the random hyprland logo / anime girl background. :(
                            },
                        })

                        hl.config({
                            input = {
                                kb_layout  = "us, th",
                                kb_variant = "",
                                kb_model   = "",
                                kb_options = "grp:toggle,caps:escape",
                                kb_rules   = "",
                                repeat_rate = 40,
                                repeat_delay = 280,


                                follow_mouse = 1,

                                sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

                                touchpad = {
                                    natural_scroll = false,
                                },
                            },
                        })

                        -- Bindings
                                local mainMod = "SUPER" -- Sets "Windows" key as main modifier

                                -- close window
                                local closeWindowBind = hl.bind(mainMod .. " + BACKSPACE", hl.dsp.window.close())  -- closeWindowBind:set_enabled(false)

                                -- open terminal
                                hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd(terminal))

                                -- exit hyprland
                                hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))

                                -- toggleLayer waybar
                                hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("~/siri-hyprland/.config/script/toggleLayer.sh; pkill hyprpaper; hyprpaper"))

                                -- Rofi
                                hl.bind(mainMod .. " + F", hl.dsp.exec_cmd("rofi -show window -show-icons"))
                                hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("rofi -show drun -show-icons"))

                                -- Open Brave
                                hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))

                                -- toggle window float
                                hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))

                                -- toggle layout
                                hl.bind(mainMod .. " + O", hl.dsp.layout("togglesplit"))    -- dwindle only

                                -- screen capture (only send to clipbaord)
                                hl.bind(mainMod .. " + SHIFT + C", hl.dsp.exec_cmd('grim -g "$(slurp)" - | wl-copy'))
                                hl.bind(mainMod .. " + C", hl.dsp.exec_cmd('grim - | wl-copy'))

                                -- focus move with vim motion
                                hl.bind(mainMod .. " + H",  hl.dsp.focus({ direction = "left" }))
                                hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
                                hl.bind(mainMod .. " + K",    hl.dsp.focus({ direction = "up" }))
                                hl.bind(mainMod .. " + J",  hl.dsp.focus({ direction = "down" }))

                                -- workspaces switch
                                for i = 1, 10 do
                                    local key = i % 10 -- 10 maps to key 0
                                    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
                                    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
                                end

                                -- special workspaces (obsidian is probably there)
                                hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
                                hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

                                -- window resize ( ctrl + vim motion )
                                hl.bind(mainMod .. " + CTRL + H", hl.dsp.window.resize({ x = -30, y = 0, relative = true }), { ["repeat"] = true })
                                hl.bind(mainMod .. " + CTRL + L", hl.dsp.window.resize({ x = 30, y = 0, relative = true }), { ["repeat"] = true })
                                hl.bind(mainMod .. " + CTRL + K", hl.dsp.window.resize({ x = 0, y = -30, relative = true }), { ["repeat"] = true })
                                hl.bind(mainMod .. " + CTRL + J", hl.dsp.window.resize({ x = 0, y = 30, relative = true }), { ["repeat"] = true })

                                -- move window  ( shift + vim motion )
                                hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ direction = "l" }))
                                hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.move({ direction = "r" }))
                                hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ direction = "u" }))
                                hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ direction = "d" }))

                                -- volume control ( fn + <F2> or <F3> ) 
                                hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 1%+"), { locked = true, repeating = true })
                                hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 1%-"),      { locked = true, repeating = true })
                                hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
                                hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })

                                -- backlight control
                                hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 3%+"),                  { locked = true, repeating = true })
                                hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 3%-"),                  { locked = true, repeating = true })


                                local suppressMaximizeRule = hl.window_rule({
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

                                -- workspace rules
                                hl.workspace_rule({
                                    workspace = "special:magic",
                                    gaps_out = 80,
                                    persistent = true,

                                })

                                hl.window_rule({
                                    match = { workspace = "special:magic" },
                                    rounding       = 10,
                                    rounding_power = 2,
                                })
