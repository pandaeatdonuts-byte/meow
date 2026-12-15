local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/i77lhm/vaderpaste/main/library.lua"))()

local window = library:window({
	name = "meow",
	size = UDim2.fromOffset(500, 650),
})

local function add_toggle(section, name, flag)
	return section:toggle({
		name = name,
		flag = flag,
		default = false,
	})
end

local render = window:tab({ name = "render" })
local cosmetics = window:tab({ name = "cosmetics" })
local world = window:tab({ name = "world" })
local misc = window:tab({ name = "misc" })
local interface = window:tab({ name = "interface" })
local configs = window:tab({ name = "configs" })

local esp = render:section({ name = "player esp" })
add_toggle(esp, "show preview window", "preview")
add_toggle(esp, "enable esp", "esp")
add_toggle(esp, "bounding boxes", "boxes")
esp:dropdown({
	name = "box type",
	flag = "box_type",
	items = { "2d", "corner", "3d" },
	multi = false,
})
add_toggle(esp, "box glow", "box_glow")
add_toggle(esp, "box fill", "box_fill")
add_toggle(esp, "animated gradients", "animated_gradients")
esp:dropdown({
	name = "esp information",
	flag = "esp_information",
	items = { "names", "weapons", "rank", "level" },
	multi = false,
})
esp:dropdown({
	name = "name preference",
	flag = "name_preference",
	items = { "display name", "username" },
	multi = false,
})
add_toggle(esp, "scale text", "scale_text")

local bars = render:section({ name = "health/ammo bars", side = "right" })
add_toggle(bars, "health bar", "health_bar")
bars:dropdown({
	name = "health bar mode",
	flag = "health_bar_mode",
	items = { "gradient", "solid", "split" },
	multi = false,
})
add_toggle(bars, "health numbers", "health_numbers")
add_toggle(bars, "smooth motion", "smooth_motion")
add_toggle(bars, "ammo bar", "ammo_bar")

local chams = render:section({ name = "chams", side = "right" })
add_toggle(chams, "enable chams", "chams")
add_toggle(chams, "inner highlight", "inner_highlight")
chams:slider({ name = "inner transparency", flag = "inner_transparency", min = 0, max = 100, default = 49 })
add_toggle(chams, "outline", "outline")
chams:slider({ name = "outline transparency", flag = "outline_transparency", min = 0, max = 100, default = 60 })
add_toggle(chams, "glow", "glow")
chams:slider({ name = "glow intensity", flag = "glow_intensity", min = 0, max = 10, default = 7.5, interval = 0.1 })
chams:slider({ name = "glow size", flag = "glow_size", min = 0, max = 10, default = 0.19, interval = 0.01 })

local theming = render:section({ name = "theming" })
for _, name in ipairs({ "box color", "glow color", "fill color", "text color", "flags color", "health color", "chams color" }) do
	theming:colorpicker({
		name = name,
		flag = name:gsub(" ", "_"),
		color = Color3.fromRGB(205, 145, 255),
	})
end

local viewmodel = cosmetics:section({ name = "viewmodel" })
add_toggle(viewmodel, "enable viewmodel offset", "viewmodel_offset")
add_toggle(viewmodel, "weapon chams", "weapon_chams")
add_toggle(viewmodel, "arms chams", "arms_chams")
add_toggle(viewmodel, "weapon wireframe", "weapon_wireframe")
add_toggle(viewmodel, "no muzzle flash", "no_muzzle_flash")
add_toggle(viewmodel, "no camera shake", "no_camera_shake")

local settings = interface:section({ name = "settings" })
settings:keybind({
	name = "ui bind",
	flag = "ui_bind",
	default = Enum.KeyCode.End,
	display = "menu",
	callback = window.set_menu_visibility,
})
settings:colorpicker({
	name = "accent",
	flag = "accent",
	color = Color3.fromRGB(160, 90, 255),
	callback = function(color)
		library:update_theme("accent", color)
	end,
})
settings:button({
	name = "unload menu",
	callback = function()
		library:unload()
	end,
})

render:open_tab()
