---------------------
----  LAYOUTS   ----
---------------------

-- See https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/ for more
hl.config({
	dwindle = {
		preserve_split = true, -- You probably want this
	},
	master = {
		new_status = "master",
		mfact = 0.55,
	},
	scrolling = {
		fullscreen_on_one_column = true,
	},
})
