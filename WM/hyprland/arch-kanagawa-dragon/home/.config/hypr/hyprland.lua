-- CTHULHU / nebu
-- Arch Linux • Hyprland 0.57.2 • Radeon RX 9060 XT
-- Kanagawa Dragon / Wayland

hl.monitor({
    output = "DP-2",
    mode = "3440x1440@144",
    position = "0x0",
    scale = 1,
    vrr = 0,
})

hl.monitor({
    output = "HDMI-A-1",
    mode = "1920x1080@60",
    position = "3440x0",
    scale = 1,
    vrr = 0,
})

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

hl.config({
    general = {
        gaps_in = 6,
        gaps_out = 14,
        border_size = 2,
        col = {
            active_border = {
                colors = {"rgba(87a987ff)", "rgba(87a987ff)"},
                angle = 45,
            },
            inactive_border = "rgba(393836ff)",
        },
        layout = "dwindle",
        resize_on_border = true,
        allow_tearing = false,
    },
    decoration = {
        rounding = 12,
        rounding_power = 2,
        active_opacity = 1.0,
        inactive_opacity = 1.0,
        shadow = {
            enabled = true,
            range = 12,
            render_power = 3,
            color = 0x66000000,
        },
        blur = {
            enabled = false,
            size = 1,
            passes = 2,
            vibrancy = 0.15,
        },
    },
    animations = { enabled = true },
    input = {
        kb_layout = "de",
        follow_mouse = 1,
        sensitivity = 0,
    },
    dwindle = { preserve_split = true },
    master = { new_status = "master", mfact = 0.50 },
    layers = { allow_new_top_layers_over_existing_fullscreen = false },
})

hl.curve("cthulhu", {
    type = "bezier",
    points = {{0.23, 1}, {0.32, 1}},
})

hl.animation({ leaf = "windows", enabled = true, speed = 4, bezier = "cthulhu" })
hl.animation({ leaf = "fade", enabled = true, speed = 3, bezier = "cthulhu" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 4, bezier = "cthulhu", style = "slide" })

local mod = "SUPER"
hl.bind(mod .. " + Return", hl.dsp.exec_cmd("kitty"))
hl.bind(mod .. " + B", hl.dsp.exec_cmd("google-chrome-stable"))
hl.bind(mod .. " + D", hl.dsp.exec_cmd("rofi -show drun"))
hl.bind(mod .. " + T", hl.dsp.exec_cmd("thunar"))
hl.bind(mod .. " + O", hl.dsp.exec_cmd("obs"))
hl.bind(mod .. " + Q", hl.dsp.window.close())
hl.bind(mod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind(mod .. " + SHIFT + F", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + SHIFT + Escape", hl.dsp.exit())

hl.bind("Print", hl.dsp.exec_cmd(
    'mkdir -p "$HOME/Screenshots" && grim -g "$(slurp)" "$HOME/Screenshots/$(date +%Y-%m-%d_%H-%M-%S_%N).png"'
))

hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"))

for _, direction in ipairs({"left", "right", "up", "down"}) do
    hl.bind(mod .. " + " .. direction, hl.dsp.focus({ direction = direction }))
end
for i = 1, 10 do
    local key = i % 10
    hl.bind(mod .. " + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Preserve the clean tiling layout; real fullscreen requests remain allowed.
hl.window_rule({
    name = "suppress-maximize",
    match = { class = ".*" },
    suppress_event = "maximize",
})

-- Borderless World of Warcraft (identified with hyprctl clients).
hl.window_rule({
    name = "wow-borderless",
    match = { class = "^wow[.]exe$" },
    border_size = 0,
    rounding = 0,
})

hl.on("hyprland.start", function()
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("wl-clip-persist --clipboard regular")
end)
