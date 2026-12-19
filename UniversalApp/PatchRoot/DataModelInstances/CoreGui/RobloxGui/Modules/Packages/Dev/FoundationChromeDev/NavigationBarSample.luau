local Parent = script:FindFirstAncestor("FoundationChromeDev").Parent.Parent
local _ = Parent.FoundationChrome.Components.NavigationBar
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
		isDocked = ConstantGetterModule(true),
		visibilityChange = ConstantGetterModule(nil),
		barPosition = ConstantGetterModule(ConstantGetterModule(UDim2.fromOffset(0, 780))),
		barSize = ConstantGetterModule(ConstantGetterModule(UDim2.fromOffset(390, 64))),
		insetVisible = ConstantGetterModule(ConstantGetterModule(true)),
		insetPosition = ConstantGetterModule(ConstantGetterModule(UDim2.fromOffset(0, 844))),
		insetSize = ConstantGetterModule(ConstantGetterModule(UDim2.fromOffset(390, 34))),
		insetColor = ConstantGetterModule(ConstantGetterModule(Color3.fromRGB(25, 25, 27))),
		insetTransparency = ConstantGetterModule(ConstantGetterModule(0)),
		background = ConstantGetterModule({ Transparency = 0, Color3 = Color3.fromRGB(25, 25, 27) }),
		onActivated = function(_) end,
		onFrameRef = function(_) end,
		onSelectionDrawn = function() end,
		onVisibilityDrawn = function() end
	}
end