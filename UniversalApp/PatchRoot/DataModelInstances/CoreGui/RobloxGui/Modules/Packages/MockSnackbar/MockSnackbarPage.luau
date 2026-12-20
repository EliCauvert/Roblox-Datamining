local MockSnackbar = script:FindFirstAncestor("MockSnackbar")
local Parent = MockSnackbar.Parent

return require(Parent.PageRuntime.routePage)(require(MockSnackbar.Generated.MockSnackbarDefinition), {
	viewModel = require(MockSnackbar.MockSnackbarViewModel),
	view = {
		react = function()
			-- upvalues: MockSnackbar (copy)
			return require(MockSnackbar.View.React.MockSnackbarView)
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