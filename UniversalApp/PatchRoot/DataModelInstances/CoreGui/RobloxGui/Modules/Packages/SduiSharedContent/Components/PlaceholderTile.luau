local Components = script:FindFirstAncestor("Components")
local PlaceholderTile = Components.PlaceholderTile

return require(Components.Parent.Parent.PageRuntime.defineView)({
	view = {
		react = function()
			-- upvalues: PlaceholderTile (copy)
			return require(PlaceholderTile.View.React.PlaceholderTileView)
		end
	}
})