local Parent = script:FindFirstAncestor("DiscoverySduiDev").Parent.Parent
local _ = Parent.DiscoverySdui.Components.SongTile
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		tile = ConstantGetterModule({
			insetImage = nil,
			isHovered = false,
			isBottomButtonHovered = false,
			shouldShowHoverState = false,
			textSizeOffset = 0,
			content = {
				titleText = "Song Title",
				image = "rbxthumb://type=GameIcon&id=1818&w=256&h=256",
				imageAspectRatio = 1,
				titleLines = 1
			},
			rootRef = function(_) end,
			onMouseEnter = function() end,
			onMouseLeave = function() end,
			onSelectionGained = function() end,
			onSelectionLost = function() end,
			onGuiStateChanged = function(_) end,
			onActivated = function() end,
			onBottomButtonMouseEnter = function() end,
			onBottomButtonMouseLeave = function() end,
			onGuiObjectChanged = function(_) end
		}),
		shouldShowDefaultFooter = ConstantGetterModule(true),
		tileNodes = ConstantGetterModule({}),
		artistText = ConstantGetterModule("Artist Name")
	}
end