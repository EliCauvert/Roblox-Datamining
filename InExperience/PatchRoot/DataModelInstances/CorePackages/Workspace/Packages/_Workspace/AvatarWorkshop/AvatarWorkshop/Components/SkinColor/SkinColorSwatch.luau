local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local StateLayerAffordance = FoundationModule.Enums.StateLayerAffordance
local UseTokensFunction = FoundationModule.Hooks.useTokens

return function(p1)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), FoundationModule (copy), StateLayerAffordance (copy)
	local UseTokensResult = UseTokensFunction()
	
	return ReactModule.createElement(FoundationModule.View, { tag = "size-full auto-y aspect-1-1 radius-circle" }, {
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