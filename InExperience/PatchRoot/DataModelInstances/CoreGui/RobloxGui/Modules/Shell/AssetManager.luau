-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local _ = game:GetService("CoreGui"):FindFirstChild("RobloxGui"):FindFirstChild("Modules"):FindFirstChild("Shell")
local CreateFunction = require(game:GetService("CorePackages").Workspace.Packages.AppCommonLib).Create

return {
	CreateShadow = function(p1)
		-- upvalues: CreateFunction (copy)
		return CreateFunction("ImageLabel")({
			Name = "Shadow",
			Image = "rbxasset://textures/ui/Shell/Buttons/Generic9ScaleShadow.png",
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 3, 1, 3),
			Position = UDim2.new(0, 0, 0, 0),
			ScaleType = Enum.ScaleType.Slice,
			SliceCenter = Rect.new(10, 10, 28, 28),
			ZIndex = p1 or 1
		})
	end
}