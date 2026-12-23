--[[
┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
┃                      Input Configuration                    ┃
┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛
]]

hl.config({
    input = {
        kb_layout = "de",
        follow_mouse = 2,
        float_switch_override_focus = 2,
    },

    render = {
        direct_scanout = 1,
    },
})


--[[
┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
┃                     Monitor Configuration                   ┃
┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛
]]

hl.monitor({
    output = "DP-2",
    mode = "3440x1440@175",
    position = "0x0",
    scale = 1.25,
    vrr = 2,
})

hl.monitor({
    output = "HDMI-A-1",
    mode = "1920x1080@60",
    position = "860x1440",
    scale = 1.0,
    vrr = 2,
})

hl.env("GDK_SCALE", "1.0")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")
