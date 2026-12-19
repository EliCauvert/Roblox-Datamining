local Parent = script:FindFirstAncestor("FoundationChromeDev").Parent.Parent
local _ = Parent.FoundationChrome.Components.NavigationRail
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		items = ConstantGetterModule({
			{
				id = "Home",
				text = "Home",
				icon = "House",
				isSecondary = false
			},
			{
				id = "Discover",
				text = "Discover",
				icon = "Play",
				isSecondary = false
			},
			{
				id = "Chat",
				text = "Chat",
				icon = "SpeechBubbleAlignCenter",
				badgeCount = 3,
				isSecondary = false
			},
			{
				id = "Avatar",
				text = "Avatar",
				icon = "CirclePerson",
				isSecondary = false
			}
		}),
		activeItemId = ConstantGetterModule("Home"),
		visibilityChange = ConstantGetterModule(nil),
		navigation = ConstantGetterModule({ hasLeading = false, hasTrailing = false }),
		hasBumpers = ConstantGetterModule(false),
		glyphs = ConstantGetterModule({ left = "ButtonL1", right = "ButtonR1" }),
		isExpanded = ConstantGetterModule(false),
		isContained = ConstantGetterModule(false),
		containedLayout = ConstantGetterModule({
			buttonsPosition = UDim2.fromOffset(8, 8),
			buttonsSize = UDim2.fromOffset(48, 0),
			navPosition = UDim2.fromOffset(8, 8),
			gap = UDim.new(0, 8)
		}),
		visible = ConstantGetterModule(ConstantGetterModule(true)),
		hintsShown = ConstantGetterModule(ConstantGetterModule(false)),
		directional = ConstantGetterModule(ConstantGetterModule(false)),
		topInsetVisible = ConstantGetterModule(ConstantGetterModule(true)),
		topInsetPosition = ConstantGetterModule(ConstantGetterModule(UDim2.fromOffset(0, 0))),
		topInsetSize = ConstantGetterModule(ConstantGetterModule(UDim2.fromOffset(72, 24))),
		railPosition = ConstantGetterModule(ConstantGetterModule(UDim2.fromOffset(0, 24))),
		railSize = ConstantGetterModule(ConstantGetterModule(UDim2.new(0, 72, 1, -24))),
		background = ConstantGetterModule({ Transparency = 0, Color3 = Color3.fromRGB(25, 25, 27) }),
		onActivated = function(_) end,
		onFrameRef = function(_) end,
		onSelectionDrawn = function() end,
		onVisibilityDrawn = function() end
	}
end