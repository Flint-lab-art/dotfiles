hl.window_rule({
	match = { class = "^(fcitx)$" },
	no_focus = true,
})

hl.window_rule({
	name = "dropdown-term-workspace",
	match = { class = "dropdown-term" },
	workspace = "special:term silent",
})

hl.window_rule({
	match = { class = "dropdown-terminal" },
	workspace = "special:terminal silent",
	float = true,
	opacity = "0.85",
})

hl.layer_rule({
	match = { namespace = "notifications" },
	blur = true,
})

hl.window_rule({
	match = { class = "^(hyprland-cheatsheet)$" },
	float = true,
	opacity = "0.94",
	blur = true,
})
