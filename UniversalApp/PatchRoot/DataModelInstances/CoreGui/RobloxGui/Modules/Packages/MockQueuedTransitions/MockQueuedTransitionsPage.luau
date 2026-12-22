local MockQueuedTransitions = script:FindFirstAncestor("MockQueuedTransitions")
local Parent = MockQueuedTransitions.Parent

return require(Parent.PageRuntime.routePage)(require(MockQueuedTransitions.Generated.MockQueuedTransitionsDefinition), {
	viewModel = require(MockQueuedTransitions.MockQueuedTransitionsViewModel),
	view = {
		react = function()
			-- upvalues: MockQueuedTransitions (copy)
			return require(MockQueuedTransitions.View.React.MockQueuedTransitionsView)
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