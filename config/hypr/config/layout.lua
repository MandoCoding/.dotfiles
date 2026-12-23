--[[ Layout rules ]]--
hl.config({
	general = {
    layout = "dwindle",
    snap = {
        enabled     = true,
        window_gap  = 10,
        monitor_gap = 10,
    },
	},
	
	misc = {
    enable_swallow = true,
    focus_on_activate = true,
    swallow_regex = "^(nautilus|btrfs-assistant.)$",
	},

	dwindle = {
    preserve_split = true,
    }
})
