-- ==========================================
-- Window Rules
-- ==========================================

-- Fcitx 输入法：不主动获取窗口焦点
hl.window_rule({
	match = { class = "^(fcitx)$" },
	no_focus = true,
})

-- 下拉终端：移动到 special:terminal 工作区
-- 使用浮动模式，并设置 85% 不透明度
hl.window_rule({
	match = { class = "dropdown-terminal" },
	workspace = "special:terminal silent",
	float = true,
	opacity = "0.85",
})

-- 微信 
hl.window_rule({
    name = "float-wechat",
    match = { class = "wechat" },
    float = true,
    center = true,
    size = { 1000, 700 },
})

-- ==========================================
-- Layer Rules
-- ==========================================

-- 系统通知：启用背景模糊效果
hl.layer_rule({
	match = { namespace = "notifications" },
	blur = true,
})

-- SwayNC 通知中心：磨砂玻璃效果
hl.layer_rule({
	match = { namespace = "^swaync-control-center$" },
	blur = true,
})

-- ==========================================
-- Application Rules
-- ==========================================

-- Hyprland Cheatsheet：
-- 设置为浮动窗口，并使用 94% 不透明度
hl.window_rule({
	match = { class = "^(hyprland-cheatsheet)$" },
	float = true,
	opacity = "0.94",
})

-- pavucontrol 音量控制：
-- 设置为浮动窗口，居中显示，固定尺寸为 800×600
hl.window_rule({
	name = "pavucontrol-float",
	match = { class = "^(org\\.pulseaudio\\.pavucontrol)$" },
	float = true,
	center = true,
	size = "800 600",
})

-- Kitty 终端：
-- 启用窗口圆角、隐藏边框、设置 85% 不透明度
-- 同时启用背景模糊，营造半透明玻璃效果
hl.window_rule({
	name = "kitty-style",
	match = { class = "^(kitty)$" },
	rounding = 12,
	border_size = 0,
	opacity = "0.85",
})
