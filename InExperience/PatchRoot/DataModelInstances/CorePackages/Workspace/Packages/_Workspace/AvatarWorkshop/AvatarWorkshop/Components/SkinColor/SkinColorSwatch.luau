-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local StateLayerAffordance = FoundationModule.Enums.StateLayerAffordance
local UseTokensFunction = FoundationModule.Hooks.useTokens
local TileShapeModule = require(AvatarWorkshop.Constants.TileShape)

return function(p1)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), FoundationModule (copy), TileShapeModule (copy), StateLayerAffordance (copy)
	local UseTokensResult = UseTokensFunction()
	
	return ReactModule.createElement(FoundationModule.View, {
		tag = "radius-circle",
		Size = UDim2.new(1, 0, 0, TileShapeModule.MAX_THUMBNAIL_HEIGHT),
		aspectRatio = {
			AspectRatio = 1,
			AspectType = Enum.AspectType.FitWithinMaxSize,
			DominantAxis = Enum.DominantAxis.Width
		}
	}, {
		Color = ReactModule.createElement(FoundationModule.View, {
			tag = "size-full radius-circle",
			backgroundStyle = { Transparency = 0, Color3 = p1.color },
			stroke = if p1.isSelected then {
				Thickness = 4,
				Color = UseTokensResult.Color.Extended.White.White_100.Color3,
				BorderStrokePosition = Enum.BorderStrokePosition.Inner
			} else nil,
			stateLayer = { affordance = StateLayerAffordance.None },
			onActivated = p1.onActivated
		})
	})
end