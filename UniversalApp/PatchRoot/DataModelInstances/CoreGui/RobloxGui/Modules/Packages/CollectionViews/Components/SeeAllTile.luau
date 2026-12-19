local Components = script:FindFirstAncestor("Components")
local SeeAllTile = Components.SeeAllTile

return require(Components.Parent.Parent.PageRuntime.defineView)({
	view = {
		react = function()
			-- upvalues: SeeAllTile (copy)
			return require(SeeAllTile.View.React.SeeAllTileView)
		end
	}
})