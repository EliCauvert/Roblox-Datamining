local MockGameInvite = script:FindFirstAncestor("MockGameInvite")
local Parent = MockGameInvite.Parent

return require(Parent.PageRuntime.routePage)(require(MockGameInvite.Generated.MockGameInviteDefinition), {
	viewModel = require(MockGameInvite.MockGameInviteViewModel),
	view = {
		react = function()
			-- upvalues: MockGameInvite (copy)
			return require(MockGameInvite.View.React.MockGameInviteView)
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