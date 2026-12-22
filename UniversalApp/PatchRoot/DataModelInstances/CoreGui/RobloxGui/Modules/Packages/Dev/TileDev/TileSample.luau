local Parent = script:FindFirstAncestor("TileDev").Parent.Parent

local function _()
	-- upvalues: Parent (copy)
	return require(Parent.Tile.Components.Tile.View.React.TileView)
end

local TileStateModule = require(script.Parent.tileState)

local _ = function(_, p1)
	return p1
end

return function()
	-- upvalues: Parent (copy), TileStateModule (copy)
	local _ = require(Parent.Tile.Components.Tile.View.React.TileView)
	
	return { tile = TileStateModule() }
end