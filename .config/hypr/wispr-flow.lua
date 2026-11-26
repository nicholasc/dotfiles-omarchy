-- Managed by whsprflow-arch. Only the real Flow Hub is affected.
hl.window_rule({
	match = { class = "^wispr-flow$", title = "^((Flow )?Hub|Wispr Flow)$" },
	float = true,
	center = true,
	size = { 1350, 850 },
	persistent_size = true,
	no_shortcuts_inhibit = true,
})

hl.window_rule({
	match = { class = "^wispr-flow$", title = "^(Status|Flow Status Indicator)$" },
	float = true,
	no_focus = true,
	no_follow_mouse = true,
	no_shortcuts_inhibit = true,
	border_size = 0,
})
