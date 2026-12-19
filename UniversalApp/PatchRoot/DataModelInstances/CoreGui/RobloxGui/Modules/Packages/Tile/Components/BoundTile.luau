local Components = script:FindFirstAncestor("Components")
local BoundTile = Components.BoundTile

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "BoundTile", defaultFocusTarget = "viewModel" }, {
	viewModel = require(BoundTile.ViewModel.BoundTileViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: BoundTile (copy)
			return require(BoundTile.View.React.BoundTileView)
		end
	}
})