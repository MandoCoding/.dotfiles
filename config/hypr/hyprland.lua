--[[
# ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
# ┃                         Source Files                        ┃
# ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛
]]--

-- main modifier
-- Shared configuration
require("config.defaults")
require("config.environment")
require("config.layout")
require("config.styling")
require("config.keybinds")
require("config.windowrules")
require("config.autostart")

-- Machine-specific configuration
local file = assert(io.open("/etc/hostname", "r"))
local hostname = file:read("*l")
file:close()

if hostname == "nixos-desktop" then
  require("config.hosts.work")
elseif hostname == "laptop" then
  require("config.hosts.laptop")
elseif hostname == "arch-home" then
  require("config.hosts.home")
else
  -- Fallback for unknown machines
  hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = "auto",
  })
  hl.config({
  	input = {
  		kb_layout = "de",
  		follow_mouse = 2,
  		float_switch_override_focus = 2,
  	},
  })


end
-- booleans
ecosystem = {
  no_update_news = true,
  no_donation_nag = true,
}

