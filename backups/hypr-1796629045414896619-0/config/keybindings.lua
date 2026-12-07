---------------------
---- KEYBINDINGS ----
---------------------

-- 导入共享变量
local vars = require("config.variables")

local mainMod = vars.mainMod
local terminal = vars.terminal
local fileManager = vars.fileManager
local menu = vars.menu

-- 打开终端
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))

-- 关闭当前窗口
hl.bind(mainMod .. " + SHIFT + q", hl.dsp.window.close())

-- 退出 Hyprland
hl.bind(
	mainMod .. " + SHIFT + C",
	hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")
)

-- 打开文件管理器
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))

-- 切换窗口浮动/平铺
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))

-- 打开菜单/启动器
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(menu))

-- 切换伪平铺 (Pseudo-tiling)
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())

-- 焦点向左移动
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
-- 焦点向右移动
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
-- 焦点向上移动
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
-- 焦点向下移动
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))

-- 呼出下拉终端
hl.bind(mainMod .. " + apostrophe", function()
	hl.exec_cmd("pypr toggle term")
end)

-- 切换到工作区 1
hl.bind(mainMod .. " + 1", hl.dsp.focus({ workspace = 1 }))
-- 切换到工作区 2
hl.bind(mainMod .. " + 2", hl.dsp.focus({ workspace = 2 }))
-- 切换到工作区 3
hl.bind(mainMod .. " + 3", hl.dsp.focus({ workspace = 3 }))
-- 切换到工作区 4
hl.bind(mainMod .. " + 4", hl.dsp.focus({ workspace = 4 }))
-- 切换到工作区 5
hl.bind(mainMod .. " + 5", hl.dsp.focus({ workspace = 5 }))
-- 切换到工作区 6
hl.bind(mainMod .. " + 6", hl.dsp.focus({ workspace = 6 }))
-- 切换到工作区 7
hl.bind(mainMod .. " + 7", hl.dsp.focus({ workspace = 7 }))
-- 切换到工作区 8
hl.bind(mainMod .. " + 8", hl.dsp.focus({ workspace = 8 }))
-- 切换到工作区 9
hl.bind(mainMod .. " + 9", hl.dsp.focus({ workspace = 9 }))
-- 切换到工作区 0
hl.bind(mainMod .. " + 0", hl.dsp.focus({ workspace = 10 }))

-- 移动窗口到工作区 1
hl.bind(mainMod .. " + SHIFT + 1", hl.dsp.window.move({ workspace = 1 }))
-- 移动窗口到工作区 2
hl.bind(mainMod .. " + SHIFT + 2", hl.dsp.window.move({ workspace = 2 }))
-- 移动窗口到工作区 3
hl.bind(mainMod .. " + SHIFT + 3", hl.dsp.window.move({ workspace = 3 }))
-- 移动窗口到工作区 4
hl.bind(mainMod .. " + SHIFT + 4", hl.dsp.window.move({ workspace = 4 }))
-- 移动窗口到工作区 5
hl.bind(mainMod .. " + SHIFT + 5", hl.dsp.window.move({ workspace = 5 }))
-- 移动窗口到工作区 6
hl.bind(mainMod .. " + SHIFT + 6", hl.dsp.window.move({ workspace = 6 }))
-- 移动窗口到工作区 7
hl.bind(mainMod .. " + SHIFT + 7", hl.dsp.window.move({ workspace = 7 }))
-- 移动窗口到工作区 8
hl.bind(mainMod .. " + SHIFT + 8", hl.dsp.window.move({ workspace = 8 }))
-- 移动窗口到工作区 9
hl.bind(mainMod .. " + SHIFT + 9", hl.dsp.window.move({ workspace = 9 }))
-- 移动窗口到工作区 10
hl.bind(mainMod .. " + SHIFT + 0", hl.dsp.window.move({ workspace = 10 }))

-- 切换 magic 特殊工作区
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
-- 移动窗口到 magic 特殊工作区
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- 切换到下一个工作区 (滚轮下)
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
-- 切换到上一个工作区 (滚轮上)
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- 鼠标拖动窗口
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
-- 鼠标调整窗口大小
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- 音量增加 5%
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
	{ locked = true, repeating = true }
)
-- 音量降低 5%
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
	{ locked = true, repeating = true }
)
-- 扬声器静音切换
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
	{ locked = true, repeating = true }
)
-- 麦克风静音切换
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
	{ locked = true, repeating = true }
)
-- 屏幕亮度增加 5%
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
-- 屏幕亮度降低 5%
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- 播放下一首
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
-- 暂停/播放
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
-- 播放/暂停
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
-- 播放上一首
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

-- 截图
if hl.plugin and hl.plugin.hyprcapture then
	-- 区域截图
	hl.bind("F1", hl.plugin.hyprcapture.open)

	-- 窗口截图
	hl.bind("F2", function()
		hl.plugin.hyprcapture.open("window")
	end)

	-- 全屏截图
	hl.bind("F3", function()
		hl.plugin.hyprcapture.open("fullscreen")
	end)
end
