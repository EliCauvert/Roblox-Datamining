local Parent = script:FindFirstAncestor("TileDev").Parent.Parent

local function _()
	-- upvalues: Parent (copy)
	return require(Parent.Tile.Components.TileFooter.View.React.TileFooterView)
end

local _ = function(_, p1)
	return p1
end

return function()
	-- upvalues: Parent (copy)
	local _ = require(Parent.Tile.Components.TileFooter.View.React.TileFooterView)
	
	return {
		leftText = "Fun with friends",
		rightText = "12K",
		leftIcon = "rbxasset://textures/ui/common/robux.png",
		sectionGap = 8,
		textIconGap = 4,
		iconWidth = 16,
		selectable = true,
		onActivated = function() end
	}
end