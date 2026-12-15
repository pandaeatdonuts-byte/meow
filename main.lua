local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/i77lhm/vaderpaste/main/library.lua"))()
local flags = library.flags

local window = library:window({
	name = "meow",
	size = UDim2.fromOffset(500, 650),
})

local tabs = {
	legit = window:tab({ name = "legit" }),
	rage = window:tab({ name = "rage" }),
	esp = window:tab({ name = "esp" }),
	visuals = window:tab({ name = "visuals" }),
	misc = window:tab({ name = "misc" }),
	configs = window:tab({ name = "configs" }),
}

local aim = tabs.legit:section({ name = "aim assist" })
aim:toggle({
	name = "enabled",
	flag = "aim_enabled",
	default = false,
})
aim:slider({
	name = "speed",
	flag = "aim_speed",
	suffix = "%",
	default = 50,
	min = 0,
	max = 100,
})
aim:dropdown({
	name = "activation",
	flag = "aim_activation",
	items = { "mouse 1", "mouse 2", "always" },
	multi = false,
})
aim:keybind({
	name = "aim key",
	flag = "aim_key",
	default = Enum.KeyCode.LeftAlt,
	display = "aim",
})

local esp = tabs.esp:section({ name = "players" })
esp:toggle({
	name = "enabled",
	flag = "esp_enabled",
	default = false,
})
esp:toggle({
	name = "bounding box",
	flag = "esp_box",
	default = false,
}):colorpicker({
	name = "box color",
	flag = "esp_box_color",
	color = Color3.fromRGB(255, 80, 80),
})
esp:toggle({
	name = "display name",
	flag = "esp_name",
	default = false,
})
esp:toggle({
	name = "health bar",
	flag = "esp_health",
	default = false,
})

local visuals = tabs.visuals:section({ name = "camera" })
visuals:slider({
	name = "camera fov",
	flag = "camera_fov",
	min = 0,
	max = 120,
	default = 90,
})
visuals:toggle({
	name = "third person",
	flag = "third_person",
	default = false,
})

local settings = tabs.configs:section({ name = "settings" })
settings:toggle({
	name = "watermark",
	flag = "watermark",
	default = false,
	callback = function(enabled)
		window.toggle_watermark(enabled)
	end,
})
settings:keybind({
	name = "UI bind",
	flag = "ui_bind",
	default = Enum.KeyCode.End,
	display = "menu",
	callback = window.set_menu_visibility,
})
settings:colorpicker({
	name = "accent",
	flag = "accent",
	color = Color3.fromRGB(100, 100, 255),
	callback = function(color)
		library:update_theme("accent", color)
	end,
})
settings:button({
	name = "Unload menu",
	callback = function()
		library:unload()
	end,
})

tabs.legit.open_tab()
