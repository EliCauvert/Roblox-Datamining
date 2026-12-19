local MockAsyncFocus = script:FindFirstAncestor("MockAsyncFocus")
local Parent = MockAsyncFocus.Parent

return require(Parent.PageRuntime.routePage)(require(MockAsyncFocus.Generated.MockAsyncFocusDefinition), {
	viewModel = require(MockAsyncFocus.MockAsyncFocusViewModel),
	view = {
		react = function()
			-- upvalues: MockAsyncFocus (copy)
			return require(MockAsyncFocus.View.React.MockAsyncFocusView)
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