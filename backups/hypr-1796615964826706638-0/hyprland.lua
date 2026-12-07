---------------------
---- MY PROGRAMS ----
---------------------


-- ===== 变量与环境 =====
require("config.variables")
require("config.env")

-- ===== 外观、布局、输入 =====
require("config.appearance")
require("config.layouts")
require("config.input")

-- ===== 显示器与权限 =====
require("config.monitor")
require("config.permissions")

-- ===== 规则（默认在前，个人在后）=====
require("config.default-rules")
require("config.rules")

-- ===== 自启动与键位 =====
require("config.autostart")
require("config.keybindings")

-- ===== 插件 =====
require("config.plugins")
