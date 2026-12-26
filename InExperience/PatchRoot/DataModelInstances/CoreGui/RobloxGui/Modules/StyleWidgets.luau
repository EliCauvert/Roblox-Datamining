-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local _ = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local CreateFunction = require(game:GetService("CorePackages").Workspace.Packages.AppCommonLib).Create
local Module = { TabSelectionHeight = 6 }

function Module.MakeTabSelectionWidget(Parent)
	-- upvalues: CreateFunction (copy), Module (copy)
	return (CreateFunction("ImageLabel")({
		Name = "TabSelection",
		Image = "rbxasset://textures/ui/Settings/MenuBarAssets/MenuSelection.png",
		Visible = false,
		BackgroundTransparency = 1,
		ScaleType = Enum.ScaleType.Slice,
		SliceCenter = Rect.new(3, 1, 4, 5),
		Size = UDim2.new(1, 0, 0, Module.TabSelectionHeight),
		Position = UDim2.new(0, 0, 1, -Module.TabSelectionHeight),
		Parent = Parent
	}))
end

return Module