local Parent = script:FindFirstAncestor("SduiSharedContentDev").Parent.Parent

local function _()
	-- upvalues: Parent (copy)
	return require(Parent.SduiSharedContent.Components.PlaceholderTile.View.React.PlaceholderTileView)
end

local _ = function(_, p1)
	return p1
end

return function()
	-- upvalues: Parent (copy)
	local _ = require(Parent.SduiSharedContent.Components.PlaceholderTile.View.React.PlaceholderTileView)
	
	return {
		layoutOrder = 1,
		zIndex = 1,
		imageAspectRatio = 1,
		titleLineCount = 2,
		titleLineWidthFraction = 0.7,
		showSubtitle = true,
		subtitleLineWidthFraction = 0.55,
		lineGap = 4,
		lineHeight = 8,
		size = UDim2.fromOffset(160, 240),
		cornerRadius = UDim.new(0, 4),
		imageCornerRadius = UDim.new(0, 8)
	}
end