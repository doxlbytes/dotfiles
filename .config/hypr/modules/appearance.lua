---------------------
---- APPEARANCE ----
---------------------

hl.config({
	general = {
		gaps_in = 3,
		gaps_out = 6,

		border_size = 1,

		col = {
			active_border = "#E5E9E9",
			inactive_border = "#454D50",
		},

		resize_on_border = false,
		allow_tearing = false,
		layout = "dwindle",
	},

	decoration = {
		rounding = 0,

		active_opacity = 1,
		inactive_opacity = 1,

		shadow = {
			enabled = true,
			range = 10,
			render_power = 3,
			color = "rgba(17,19,21,0.28)",
		},

		blur = {
			enabled = true,
			size = 5,
			passes = 3,
			new_optimizations = true,
			xray = false,
		},
	},
})
