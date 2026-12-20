local MockViewSwitching = script:FindFirstAncestor("MockViewSwitching")
local Parent = MockViewSwitching.Parent

return require(Parent.PageRuntime.routePage)(require(MockViewSwitching.Generated.MockViewSwitchingDefinition), {
	viewModel = require(MockViewSwitching.MockViewSwitchingViewModel),
	view = {
		react = function()
			-- upvalues: MockViewSwitching (copy)
			return require(MockViewSwitching.View.React.MockViewSwitchingView)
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