hl.config({
	general = {
		gaps_in = 4.717,
		gaps_out = 9.434,

		border_size = 1,

		col = {
			active_border = nixSettings.style.accentColor .. "ee",
			inactive_border = "rgba(7f7f7f44)",
		},

		resize_on_border = false,

		allow_tearing = false,

		layout = "scrolling",
	},

	scrolling = {
		column_width = 0.618
	},

	decoration = {
		rounding = 12,
		rounding_power = 2,

		active_opacity = 0.95,
		inactive_opacity = 0.9,
		border_part_of_window = false,

		shadow = {
			enabled = false,
		},

		blur = {
			enabled = true,
			size = 2,
			passes = 2,
		},
	},

	xwayland = {
		force_zero_scaling = true,
	},
})

hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
hl.workspace_rule({ workspace = "f[1]", gaps_out = 0, gaps_in = 0 })
hl.window_rule({
	name = "no-gaps-wtv1",
	match = { float = false, workspace = "w[tv1]" },
	border_size = 0,
	rounding = 0,
})
hl.window_rule({
	name = "no-gaps-f1",
	match = { float = false, workspace = "f[1]" },
	border_size = 0,
	rounding = 0,
})

hl.config({
	dwindle = {
		preserve_split = true,
	},
})

hl.config({
	scrolling = {
		fullscreen_on_one_column = true,
	},
})

hl.config({
	misc = {
		force_default_wallpaper = 0,
		disable_hyprland_logo = false,
		disable_splash_rendering = true,
	},
})