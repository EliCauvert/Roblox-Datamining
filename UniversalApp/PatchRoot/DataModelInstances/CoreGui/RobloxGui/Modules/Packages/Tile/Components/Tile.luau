local Components = script:FindFirstAncestor("Components")
local Tile = Components.Tile

return require(Components.Parent.Parent.PageRuntime.defineView)({
	view = {
		react = function()
			-- upvalues: Tile (copy)
			return require(Tile.View.React.TileView)
		end
	}
})