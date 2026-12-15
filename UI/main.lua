local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local parent = (gethui and gethui()) or game:GetService("CoreGui")
local old = parent:FindFirstChild("LilacUI")
if old then
	old:Destroy()
end

local colors = {
	background = Color3.fromRGB(0, 0, 0),
	container = Color3.fromRGB(7, 7, 10),
	panel = Color3.fromRGB(10, 10, 14),
	border = Color3.fromRGB(24, 25, 38),
	outer = Color3.fromRGB(54, 58, 79),
	text = Color3.fromRGB(202, 211, 245),
	muted = Color3.fromRGB(120, 120, 135),
	accent = Color3.fromRGB(198, 160, 246),
	accent2 = Color3.fromRGB(183, 189, 248),
}

local gui = Instance.new("ScreenGui")
gui.Name = "LilacUI"
gui.ResetOnSpawn = false
gui.DisplayOrder = 999999
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = parent

local function make(class, props)
	local object = Instance.new(class)
	for key, value in pairs(props) do
		object[key] = value
	end
	return object
end

local function label(parentObject, text, size, position, color)
	return make("TextLabel", {
		Parent = parentObject,
		BackgroundTransparency = 1,
		Font = Enum.Font.BuilderSans,
		Text = text,
		TextColor3 = color or colors.text,
		TextSize = size or 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		Position = position,
		Size = UDim2.new(1, 0, 0, 18),
	})
end

local window = make("Frame", {
	Parent = gui,
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(548, 520),
	BackgroundColor3 = colors.outer,
	BorderSizePixel = 0,
})
make("UIStroke", { Parent = window, Color = colors.accent, Thickness = 1 })

local inner = make("Frame", {
	Parent = window,
	Position = UDim2.fromOffset(2, 2),
	Size = UDim2.new(1, -4, 1, -4),
	BackgroundColor3 = colors.background,
	BorderSizePixel = 0,
})

local title = label(inner, "lilac - discord.gg/uselilac", 12, UDim2.fromOffset(12, 7), colors.text)
title.Size = UDim2.new(0.7, 0, 0, 18)
label(inner, "purrfect :3", 12, UDim2.new(0, -12, 0, 7), colors.text).TextXAlignment = Enum.TextXAlignment.Right

local topLine = make("Frame", {
	Parent = inner,
	Position = UDim2.new(0, 0, 0, 29),
	Size = UDim2.new(1, 0, 0, 2),
	BackgroundColor3 = colors.accent,
	BorderSizePixel = 0,
})
make("UIGradient", {
	Parent = topLine,
	Color = ColorSequence.new(colors.accent2, colors.accent),
})

local tabBar = make("Frame", {
	Parent = inner,
	Position = UDim2.fromOffset(14, 36),
	Size = UDim2.new(1, -28, 0, 27),
	BackgroundTransparency = 1,
})
make("UIListLayout", {
	Parent = tabBar,
	FillDirection = Enum.FillDirection.Horizontal,
	HorizontalFlex = Enum.UIFlexAlignment.Fill,
	Padding = UDim.new(0, 4),
})

local content = make("Frame", {
	Parent = inner,
	Position = UDim2.fromOffset(14, 67),
	Size = UDim2.new(1, -28, 1, -80),
	BackgroundColor3 = colors.container,
	BorderColor3 = colors.border,
})

local pages = {}
local function createPage(name)
	local page = make("Frame", {
		Parent = content,
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		Visible = false,
	})
	local button = make("TextButton", {
		Parent = tabBar,
		BackgroundTransparency = 1,
		Font = Enum.Font.BuilderSans,
		Text = name,
		TextColor3 = colors.muted,
		TextSize = 12,
		AutoButtonColor = false,
	})
	local underline = make("Frame", {
		Parent = button,
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 1, 0),
		Size = UDim2.new(0.75, 0, 0, 2),
		BackgroundColor3 = colors.accent,
		Visible = false,
		BorderSizePixel = 0,
	})
	pages[name] = { page = page, button = button, underline = underline }
	button.MouseButton1Click:Connect(function()
		for _, item in pairs(pages) do
			item.page.Visible = false
			item.underline.Visible = false
			item.button.TextColor3 = colors.muted
		end
		page.Visible = true
		underline.Visible = true
		button.TextColor3 = colors.text
	end)
	return page
end

local function section(parentObject, name, position, size)
	local frame = make("Frame", {
		Parent = parentObject,
		Position = position,
		Size = size,
		BackgroundColor3 = colors.panel,
		BorderColor3 = colors.border,
	})
	label(frame, name, 12, UDim2.fromOffset(8, 4), colors.text)
	return frame
end

local function checkbox(parentObject, name, y)
	local box = make("TextButton", {
		Parent = parentObject,
		Position = UDim2.fromOffset(10, y),
		Size = UDim2.fromOffset(14, 14),
		BackgroundColor3 = colors.background,
		BorderColor3 = colors.border,
		Text = "",
		AutoButtonColor = false,
	})
	local check = make("Frame", {
		Parent = box,
		Position = UDim2.fromOffset(3, 3),
		Size = UDim2.fromOffset(8, 8),
		BackgroundColor3 = colors.accent,
		Visible = false,
		BorderSizePixel = 0,
	})
	label(parentObject, name, 12, UDim2.fromOffset(30, y - 2), colors.text)
	box.MouseButton1Click:Connect(function()
		check.Visible = not check.Visible
	end)
end

local function slider(parentObject, name, value, y, suffix)
	label(parentObject, name, 12, UDim2.fromOffset(30, y - 2), colors.text)
	local valueLabel = label(parentObject, tostring(value) .. (suffix or ""), 12, UDim2.new(1, -78, 0, y - 2), colors.text)
	valueLabel.TextXAlignment = Enum.TextXAlignment.Right
	local track = make("Frame", {
		Parent = parentObject,
		Position = UDim2.fromOffset(30, y + 14),
		Size = UDim2.new(1, -54, 0, 5),
		BackgroundColor3 = colors.background,
		BorderColor3 = colors.border,
	})
	local fill = make("Frame", {
		Parent = track,
		Size = UDim2.new(0.5, 0, 1, 0),
		BackgroundColor3 = colors.accent,
		BorderSizePixel = 0,
	})
	label(parentObject, "-", 12, UDim2.fromOffset(16, y + 7), colors.muted)
	label(parentObject, "+", 12, UDim2.new(1, -20, 0, y + 7), colors.muted)
	local dragging = false
	track.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = true end
	end)
	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
			fill.Size = UDim2.new(math.clamp((input.Position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1), 0, 1, 0)
		end
	end)
end

local legit = createPage("Legit")
for _, name in ipairs({ "Rage", "Render", "Cosmetics", "World", "Misc", "Interface", "Configs" }) do createPage(name) end
local left = section(legit, "Aim Assist", UDim2.fromOffset(8, 8), UDim2.fromOffset(250, 420))
local right = section(legit, "Silent Aim", UDim2.fromOffset(266, 8), UDim2.fromOffset(250, 185))
local trigger = section(legit, "Triggerbot", UDim2.fromOffset(266, 201), UDim2.fromOffset(250, 215))

checkbox(left, "Enable Aim Assist", 29)
label(left, "Keybind", 12, UDim2.fromOffset(30, 48), colors.text)
label(left, "[mb2]", 12, UDim2.new(1, -72, 0, 48), colors.text).TextXAlignment = Enum.TextXAlignment.Right
slider(left, "Speed", 50, 72, "%")
slider(left, "Smoothing", 50, 104, "%")
slider(left, "Randomness", 0, 136, "%")
slider(left, "Field of View", 500, 168, "°")
slider(left, "Reaction Time", 0, 200, " ms")
slider(left, "Surface Reduction", 0, 232, "%")
label(left, "Target Part", 12, UDim2.fromOffset(30, 267), colors.text)
checkbox(left, "Draw FOV Circle", 292)
checkbox(left, "Wall Check", 316)
checkbox(left, "Katana Deflection Check", 340)
checkbox(left, "Deactivate On Melee/Utility", 364)
checkbox(left, "Scope Check", 388)

checkbox(right, "Enable Silent Aim", 29)
checkbox(right, "Manipulation", 53)
checkbox(right, "Manipulated Indicator", 77)
slider(right, "Field of View", 120, 101, "°")
checkbox(right, "Draw FOV Circle", 135)
slider(right, "Hit Chance", 100, 159, "%")

checkbox(trigger, "Enable Triggerbot", 29)
slider(trigger, "Reaction Time", 50, 53, " ms")
slider(trigger, "Release Time", 50, 85, " ms")
slider(trigger, "Miss Chance", 0, 117, "%")
checkbox(trigger, "Katana Deflection Check", 151)
checkbox(trigger, "Scope Check", 175)

pages.Legit.page.Visible = true
pages.Legit.underline.Visible = true
pages.Legit.button.TextColor3 = colors.text

local draggingWindow
local dragStart
local startPosition
window.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		draggingWindow = true
		dragStart = input.Position
		startPosition = window.Position
	end
end)
UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then draggingWindow = false end
end)
UserInputService.InputChanged:Connect(function(input)
	if draggingWindow and input.UserInputType == Enum.UserInputType.MouseMovement then
		local delta = input.Position - dragStart
		window.Position = UDim2.new(startPosition.X.Scale, startPosition.X.Offset + delta.X, startPosition.Y.Scale, startPosition.Y.Offset + delta.Y)
	end
end)
