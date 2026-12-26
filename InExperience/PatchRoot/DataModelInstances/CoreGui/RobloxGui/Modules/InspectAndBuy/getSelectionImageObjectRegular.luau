-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ColorsModule = require(script.Parent.Colors)

return function()
	-- upvalues: ColorsModule (copy)
	local Image = Instance.new("ImageLabel")
	Image.Image = "rbxasset://textures/ui/InspectMenu/selection_regular.png"
	Image.ImageColor3 = ColorsModule.White
	Image.ScaleType = Enum.ScaleType.Slice
	Image.SliceCenter = Rect.new(5, 5, 120, 20)
	Image.BackgroundTransparency = 1
	Image.Size = UDim2.new(1, 0, 1, 0)
	
	return Image
end