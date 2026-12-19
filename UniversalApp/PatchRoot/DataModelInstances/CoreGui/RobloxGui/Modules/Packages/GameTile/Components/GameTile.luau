local Components = script:FindFirstAncestor("Components")
local GameTile = Components.GameTile

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "GameTile" }, {
	viewModel = require(GameTile.ViewModel.GameTileViewModel),
	extensions = {
		key = function(p1): string
			return (tostring(p1.universeId))
		end
	},
	view = {
		react = function()
			-- upvalues: GameTile (copy)
			return require(GameTile.View.React.GameTileView)
		end
	}
})