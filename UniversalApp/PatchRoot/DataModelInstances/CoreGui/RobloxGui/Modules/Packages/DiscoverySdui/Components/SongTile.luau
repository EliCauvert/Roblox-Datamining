local Components = script:FindFirstAncestor("Components")
local SongTile = Components.SongTile

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "SongTile" }, {
	viewModel = require(SongTile.ViewModel.SongTileViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: SongTile (copy)
			return require(SongTile.View.React.SongTileView)
		end
	}
})