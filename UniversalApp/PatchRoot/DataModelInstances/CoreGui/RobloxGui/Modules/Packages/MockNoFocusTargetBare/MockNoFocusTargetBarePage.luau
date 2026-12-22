local MockNoFocusTargetBare = script:FindFirstAncestor("MockNoFocusTargetBare")
local Parent = MockNoFocusTargetBare.Parent

return require(Parent.PageRuntime.routePage)(require(MockNoFocusTargetBare.Generated.MockNoFocusTargetBareDefinition), {
	viewModel = require(MockNoFocusTargetBare.MockNoFocusTargetBareViewModel),
	view = {
		react = function()
			-- upvalues: MockNoFocusTargetBare (copy)
			return require(MockNoFocusTargetBare.View.React.MockNoFocusTargetBareView)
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