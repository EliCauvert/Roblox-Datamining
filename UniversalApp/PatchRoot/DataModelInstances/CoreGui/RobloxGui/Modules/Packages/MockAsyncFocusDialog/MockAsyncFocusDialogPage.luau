local MockAsyncFocusDialog = script:FindFirstAncestor("MockAsyncFocusDialog")
local Parent = MockAsyncFocusDialog.Parent

return require(Parent.PageRuntime.routePage)(require(MockAsyncFocusDialog.Generated.MockAsyncFocusDialogDefinition), {
	viewModel = require(MockAsyncFocusDialog.MockAsyncFocusDialogViewModel),
	view = {
		react = function()
			-- upvalues: MockAsyncFocusDialog (copy)
			return require(MockAsyncFocusDialog.View.React.MockAsyncFocusDialogView)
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