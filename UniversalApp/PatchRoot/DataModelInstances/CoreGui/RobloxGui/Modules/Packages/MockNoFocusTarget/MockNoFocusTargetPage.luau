local MockNoFocusTarget = script:FindFirstAncestor("MockNoFocusTarget")
local Parent = MockNoFocusTarget.Parent

return require(Parent.PageRuntime.routePage)(require(MockNoFocusTarget.Generated.MockNoFocusTargetDefinition), {
	viewModel = require(MockNoFocusTarget.MockNoFocusTargetViewModel),
	view = {
		react = function()
			-- upvalues: MockNoFocusTarget (copy)
			return require(MockNoFocusTarget.View.React.MockNoFocusTargetView)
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