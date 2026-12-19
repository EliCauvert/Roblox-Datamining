local Parent = script:FindFirstAncestor("GameTileDev").Parent.Parent

local function _()
	-- upvalues: Parent (copy)
	return require(Parent.GameTile.Components.GameTileHiddenState.View.React.GameTileHiddenStateView)
end

local _ = function(_, p1)
	return p1
end

return function()
	-- upvalues: Parent (copy)
	local _ = require(Parent.GameTile.Components.GameTileHiddenState.View.React.GameTileHiddenStateView)
	
	return {
		containerTag = "col align-x-center align-y-center gap-small size-full padding-medium radius-medium bg-surface-100",
		onUndoActivated = function() end
	}
end