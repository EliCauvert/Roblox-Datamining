local _ = script:FindFirstAncestor("TileDev").Parent.Parent

local function noop() end

return function()
	-- upvalues: noop (copy)
	return {
		insetImage = nil,
		isHovered = false,
		isBottomButtonHovered = false,
		shouldShowHoverState = false,
		textSizeOffset = 0,
		content = {
			titleText = "Crossroads",
			image = "rbxthumb://type=GameIcon&id=1818&w=256&h=256",
			imageAspectRatio = 1,
			titleLines = 2,
			isContained = false,
			isDisabled = false,
			cornerRadius = 8
		},
		rootRef = function(_) end,
		onMouseEnter = noop,
		onMouseLeave = noop,
		onSelectionGained = noop,
		onSelectionLost = noop,
		onGuiStateChanged = function(_) end,
		onActivated = noop,
		onBottomButtonMouseEnter = noop,
		onBottomButtonMouseLeave = noop,
		onGuiObjectChanged = function(_) end
	}
end