-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local StatusIndicator = FoundationModule.StatusIndicator
local View = FoundationModule.View
local StatusIndicatorShape = FoundationModule.Enums.StatusIndicatorShape
local StatusIndicatorVariant = FoundationModule.Enums.StatusIndicatorVariant
local UseTokensFunction = FoundationModule.Hooks.useTokens

return function(Frame)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), View (copy), StatusIndicator (copy), StatusIndicatorVariant (copy), StatusIndicatorShape (copy)
	local Size800 = UseTokensFunction().Size.Size_800
	
	return ReactModule.createElement(View, {
		tag = "align-x-center align-y-center",
		LayoutOrder = Frame.LayoutOrder,
		Size = UDim2.fromOffset(Size800, Size800)
	}, {
		AttentionDot = ReactModule.createElement(StatusIndicator, {
			variant = StatusIndicatorVariant.Emphasis,
			shape = StatusIndicatorShape.Circle,
			testId = Frame.testId
		})
	})
end