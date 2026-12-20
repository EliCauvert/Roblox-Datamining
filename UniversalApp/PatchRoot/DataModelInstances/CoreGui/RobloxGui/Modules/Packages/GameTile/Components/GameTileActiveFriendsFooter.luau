local Components = script:FindFirstAncestor("Components")
local GameTileActiveFriendsFooter = Components.GameTileActiveFriendsFooter

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "GameTileActiveFriendsFooter" }, {
	viewModel = require(GameTileActiveFriendsFooter.ViewModel.GameTileActiveFriendsFooterViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: GameTileActiveFriendsFooter (copy)
			return require(GameTileActiveFriendsFooter.View.React.GameTileActiveFriendsFooterView)
		end
	}
})