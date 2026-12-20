local Parent = script:FindFirstAncestor("CollectionViewsDev").Parent.Parent

local function _()
	-- upvalues: Parent (copy)
	return require(Parent.CollectionViews.Components.SeeAllTile.View.React.SeeAllTileView)
end

local _ = function(_, p1)
	return p1
end

return function()
	-- upvalues: Parent (copy)
	local _ = require(Parent.CollectionViews.Components.SeeAllTile.View.React.SeeAllTileView)
	
	return {
		layoutOrder = 1,
		title = "See all",
		testId = "SeeAllTile",
		size = UDim2.fromOffset(160, 200),
		onActivated = function() end
	}
end