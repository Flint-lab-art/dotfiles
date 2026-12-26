-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function()
	hl.exec_cmd("hyprpm reload")
	hl.exec_cmd("waybar")
	hl.exec_cmd("fcitx5 -d --replace")
	hl.exec_cmd("hyprpaper")
	hl.exec_cmd("hyprscratch init")
	hl.exec_cmd("pypr")
	hl.exec_cmd("swaync")
	hl.exec_cmd("hypridle")
	hl.exec_cmd("xwayland-satellite -auth ~/.Xauthority")
	-- hl.exec_cmd("vicinae server")
end)
