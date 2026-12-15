local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/BugBuster3000/sametlibs/refs/heads/main/Reptillian/Source"))()

local Window = Library:Window({
	Name = "meow",
	SubName = "private",
	Logo = "rbxassetid://87164864893141",
})

local function toggle(section, name, flag)
	return section:Toggle({ Name = name, Flag = flag, Default = false })
end

local render = Window:Page({ Name = "Render" })
local left = render:Section({ Name = "Player ESP", Side = 1 })
local right = render:Section({ Name = "Theming", Side = 2 })

toggle(left, "Show Preview Window", "preview")
toggle(left, "Enable ESP", "esp")
toggle(left, "Bounding Boxes", "boxes")
left:Dropdown({ Name = "Box Type", Flag = "box_type", Items = { "2D", "Corner", "Three Dimensional" }, Default = "2D" })
toggle(left, "Box Glow", "box_glow")
toggle(left, "Box Fill", "box_fill")
toggle(left, "Animated Gradients", "animated_gradients")
left:Dropdown({ Name = "ESP Information", Flag = "esp_information", Items = { "Names", "Weapons", "Rank", "Level" }, Default = "Names" })
left:Dropdown({ Name = "Name Preference", Flag = "name_preference", Items = { "Display Name", "Username" }, Default = "Display Name" })
toggle(left, "Scale Text", "scale_text")

local health = left:Section({ Name = "Health/Ammo Bars", Side = 1 })
toggle(health, "Health Bar", "health_bar")
health:Dropdown({ Name = "Health Bar Mode", Flag = "health_bar_mode", Items = { "Gradient", "Solid", "Split" }, Default = "Gradient" })
toggle(health, "Health Numbers", "health_numbers")
toggle(health, "Smooth Motion (aka velocity)", "smooth_motion")
toggle(health, "Ammo Bar", "ammo_bar")

local viewmodel = left:Section({ Name = "Viewmodel", Side = 1 })
toggle(viewmodel, "Enable Viewmodel Offset", "viewmodel_offset")
toggle(viewmodel, "Weapon Chams", "weapon_chams")
toggle(viewmodel, "Arms Chams", "arms_chams")
toggle(viewmodel, "Weapon Wireframe", "weapon_wireframe")
toggle(viewmodel, "Arms Wireframe", "arms_wireframe")
toggle(viewmodel, "No Muzzle Flash", "no_muzzle_flash")
toggle(viewmodel, "No Camera Shake", "no_camera_shake")

for _, name in ipairs({ "Box Color", "Box Color 2", "Glow Color", "Glow Color 2", "Fill Color", "Fill Color 2", "Text Color", "Flags Color", "Health Color", "Health Color 2", "Health Color 3", "Chams Inner Color", "Chams Outline Color", "Chams Glow Color" }) do
	right:Label({ Name = name }):Colorpicker({
		Flag = name:gsub("%s+", "_"):lower(),
		Default = Color3.fromRGB(205, 145, 255),
		Alpha = 1,
	})
end

local chams = right:Section({ Name = "Chams", Side = 2 })
toggle(chams, "Enable Chams", "chams")
toggle(chams, "Inner Highlight", "inner_highlight")
chams:Slider({ Name = "Inner Transparency", Flag = "inner_transparency", Min = 0, Max = 100, Default = 49 })
toggle(chams, "Outline", "outline")
chams:Slider({ Name = "Outline Transparency", Flag = "outline_transparency", Min = 0, Max = 100, Default = 60 })
toggle(chams, "Glow", "glow")
chams:Slider({ Name = "Glow Intensity", Flag = "glow_intensity", Min = 0, Max = 10, Default = 7.5, Decimals = 1 })
chams:Slider({ Name = "Glow Size", Flag = "glow_size", Min = 0, Max = 10, Default = 0.19, Decimals = 2 })

local utility = right:Section({ Name = "Utility ESP", Side = 2 })
toggle(utility, "Enable Utility ESP", "utility_esp")

for _, name in ipairs({ "Legit", "Rage", "Cosmetics", "World", "Misc", "Interface", "Configs" }) do
	Window:Page({ Name = name })
end

render:Open()
