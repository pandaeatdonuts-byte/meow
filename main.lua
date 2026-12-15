local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/pandaeatdonuts-byte/meow/main/UI/library.lua"))()
local flags = library.flags

local window = library:window({
	name = "meow",
	size = UDim2.fromOffset(500, 650),
})

local main = window:tab({ name = "main" })
local section = main:section({ name = "settings" })

section:toggle({
	name = "enabled",
	flag = "enabled",
	default = false,
})

section:button({
	name = "unload",
	callback = function()
		library:unload()
	end,
})

main:open_tab()
