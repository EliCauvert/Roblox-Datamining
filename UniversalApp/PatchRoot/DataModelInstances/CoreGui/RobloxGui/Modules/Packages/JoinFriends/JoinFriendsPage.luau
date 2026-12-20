local JoinFriends = script:FindFirstAncestor("JoinFriends")
local Parent = JoinFriends.Parent

return require(Parent.PageRuntime.routePage)(require(JoinFriends.Generated.JoinFriendsDefinition), {
	viewModel = require(Parent.PageRuntime.emptyViewModel),
	view = {
		react = function()
			-- upvalues: Parent (copy)
			return require(Parent.PageRuntime.View.React.blankView)
		end
	},
	runtime = {
		react = function()
			-- upvalues: Parent (copy)
			return require(Parent.PageRuntime.View.React.pageRuntimeReact)
		end
	},
	extensions = {}
})