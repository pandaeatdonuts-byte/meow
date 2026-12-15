local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/pandaeatdonuts-byte/meow/main/UI/library.lua?v=1e230be"))()
local flags = library.flags

local window = library:window({
	name = "lilac - discord.gg/uselilac",
	size = UDim2.fromOffset(520, 520),
})

local legit = window:tab({ name = "legit" })
local rage = window:tab({ name = "rage" })
local render = window:tab({ name = "render" })
local cosmetics = window:tab({ name = "cosmetics" })
local world = window:tab({ name = "world" })
local misc = window:tab({ name = "misc" })
local interface = window:tab({ name = "interface" })
local configs = window:tab({ name = "configs" })

local function toggle(section, name, flag)
	return section:toggle({
		name = name,
		flag = flag,
		default = false,
	})
end

local aim = legit:section({ name = "aim assist" })
toggle(aim, "enable aim assist", "aim_enabled")
aim:keybind({ name = "keybind", flag = "aim_key", default = Enum.KeyCode.End, display = "aim" })
aim:slider({ name = "speed", flag = "aim_speed", suffix = "%", min = 0, max = 100, default = 50 })
aim:slider({ name = "smoothing", flag = "aim_smoothing", suffix = "%", min = 0, max = 100, default = 50 })
aim:slider({ name = "randomness", flag = "aim_randomness", suffix = "%", min = 0, max = 100, default = 0 })
aim:slider({ name = "field of view", flag = "aim_fov", suffix = "°", min = 0, max = 500, default = 500 })
aim:slider({ name = "reaction time", flag = "aim_reaction", suffix = " ms", min = 0, max = 1000, default = 0 })
aim:slider({ name = "surface reduction", flag = "aim_surface", suffix = "%", min = 0, max = 100, default = 0 })
aim:dropdown({ name = "target part", flag = "aim_target", items = { "Head", "Body", "Closest" }, multi = false })
toggle(aim, "draw fov circle", "aim_draw_fov")
toggle(aim, "wall check", "aim_wall_check")
toggle(aim, "katana deflection check", "aim_katana_check")
toggle(aim, "deactivate on melee/utility", "aim_deactivate_utility")
toggle(aim, "scope check", "aim_scope_check")
toggle(aim, "sticky target", "aim_sticky")
toggle(aim, "predict projectiles", "aim_projectiles")

local silent = legit:section({ name = "silent aim", side = "right" })
toggle(silent, "enable silent aim", "silent_enabled")
toggle(silent, "manipulation", "silent_manipulation")
toggle(silent, "manipulation indicator", "silent_indicator")
silent:slider({ name = "field of view", flag = "silent_fov", suffix = "°", min = 0, max = 180, default = 120 })
toggle(silent, "draw fov circle", "silent_draw_fov")
silent:slider({ name = "hit chance", flag = "silent_hit_chance", suffix = "%", min = 0, max = 100, default = 100 })
silent:dropdown({ name = "target part", flag = "silent_target", items = { "Head", "Body", "Closest" }, multi = false })
toggle(silent, "katana deflection check", "silent_katana_check")

local trigger = legit:section({ name = "triggerbot", side = "right" })
toggle(trigger, "enable triggerbot", "trigger_enabled")
trigger:slider({ name = "reaction time", flag = "trigger_reaction", suffix = " ms", min = 0, max = 500, default = 50 })
trigger:slider({ name = "release time", flag = "trigger_release", suffix = " ms", min = 0, max = 500, default = 50 })
trigger:slider({ name = "miss chance", flag = "trigger_miss", suffix = "%", min = 0, max = 100, default = 0 })
toggle(trigger, "katana deflection check", "trigger_katana_check")
toggle(trigger, "scope check", "trigger_scope_check")
trigger:dropdown({ name = "part blacklist", flag = "trigger_blacklist", items = { "none", "head", "body" }, multi = false })

local esp = render:section({ name = "player esp" })
toggle(esp, "enable esp", "esp_enabled")
toggle(esp, "bounding boxes", "esp_boxes")
toggle(esp, "health bar", "esp_health")
toggle(esp, "display name", "esp_names")
toggle(esp, "held weapon", "esp_weapon")
toggle(esp, "distance", "esp_distance")
toggle(esp, "skeleton", "esp_skeleton")

local render_settings = render:section({ name = "render settings", side = "right" })
render_settings:colorpicker({ name = "box color", flag = "box_color", color = Color3.fromRGB(180, 130, 255) })
render_settings:colorpicker({ name = "text color", flag = "text_color", color = Color3.fromRGB(255, 255, 255) })
render_settings:slider({ name = "text size", flag = "text_size", min = 8, max = 24, default = 13 })
toggle(render_settings, "watermark", "watermark")

local interface_settings = interface:section({ name = "interface" })
interface_settings:keybind({ name = "menu key", flag = "menu_key", default = Enum.KeyCode.End, display = "menu", callback = window.set_menu_visibility })
interface_settings:colorpicker({ name = "accent", flag = "accent", color = Color3.fromRGB(170, 120, 255), callback = function(color)
	library:update_theme("accent", color)
end })
interface_settings:button({ name = "unload", callback = function()
	library:unload()
end })

legit:open_tab()
