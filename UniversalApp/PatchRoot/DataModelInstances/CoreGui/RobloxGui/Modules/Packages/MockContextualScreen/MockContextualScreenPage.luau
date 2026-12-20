local MockContextualScreen = script:FindFirstAncestor("MockContextualScreen")
local Parent = MockContextualScreen.Parent

return require(Parent.PageRuntime.routePage)(require(MockContextualScreen.Generated.MockContextualScreenDefinition), {
	viewModel = require(MockContextualScreen.MockContextualScreenViewModel),
	view = {
		react = function()
			-- upvalues: MockContextualScreen (copy)
			return require(MockContextualScreen.View.React.MockContextualScreenView)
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