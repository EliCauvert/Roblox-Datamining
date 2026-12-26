-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("VirtualEvents").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local View = FoundationModule.View
local Skeleton = FoundationModule.Skeleton
local Radius = FoundationModule.Enums.Radius
local UseTokensFunction = FoundationModule.Hooks.useTokens

return ReactModule.memo(function()
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), View (copy), Skeleton (copy), Radius (copy)
	return ReactModule.createElement(View, {
		ClipsDescendants = true,
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1)
	}, {
		Skeleton = ReactModule.createElement(Skeleton, {
			Size = UDim2.new(1, 0, 1, UseTokensFunction().Radius.Large),
			radius = Radius.Large
		})
	})
end)