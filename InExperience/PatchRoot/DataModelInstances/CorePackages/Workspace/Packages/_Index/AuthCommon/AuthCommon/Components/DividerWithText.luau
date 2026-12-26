-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local ReactModule = require(Parent.React)
local GetTextSizeFunction = require(Parent.Style).GetTextSize
local NormalizeFontFaceFunction = require(Parent.Foundation).Utility.normalizeFontFace

return function(p1)
	-- upvalues: GetTextSizeFunction (copy), ReactModule (copy), NormalizeFontFaceFunction (copy)
	local X: number = GetTextSizeFunction(p1.text, p1.fontSize, p1.font, Vector2.new(math.huge, p1.fontSize), { addTemporaryPadding = false }).X
	
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		LayoutOrder = p1.layoutOrder,
		Size = if p1.size then p1.size else UDim2.new(0, p1.width, 0, p1.height)
	}, ReactModule.createElement("Frame", {
		Position = UDim2.new(0, 0, 0.5, 0),
		Size = UDim2.new(0.5, -X / 2 - p1.padding, 0, 1),
		BackgroundTransparency = p1.transparency,
		BackgroundColor3 = p1.color3
	}), ReactModule.createElement("Frame", {
		Position = UDim2.new(0.5, X / 2 + p1.padding, 0.5, 0),
		Size = UDim2.new(0.5, -X / 2 - p1.padding, 0, 1),
		BackgroundTransparency = p1.transparency,
		BackgroundColor3 = p1.color3
	}), ReactModule.createElement("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Text = p1.text,
		TextSize = p1.fontSize,
		FontFace = NormalizeFontFaceFunction(p1.font),
		TextXAlignment = Enum.TextXAlignment.Center,
		TextYAlignment = Enum.TextYAlignment.Center,
		TextTransparency = p1.transparency,
		TextColor3 = p1.color3
	}))
end