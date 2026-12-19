local Components = script:FindFirstAncestor("Components")
local FriendRequestButton = Components.FriendRequestButton

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "FriendRequestButton" }, {
	viewModel = require(FriendRequestButton.FriendRequestButtonViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: FriendRequestButton (copy)
			return require(FriendRequestButton.View.React.FriendRequestButtonView)
		end
	}
})