hl.window_rule({
	name = "Terminal",
	match = { class = "Alacritty" },
	opacity = 0.90,
})

hl.window_rule({
	name = "Spotify",
	match = { class = "Spotify" },
	workspace = "special:spotify",
	float = true,
	center = true,
	size = { "monitor_w * 0.6", "monitor_h * 0.7" },
})
