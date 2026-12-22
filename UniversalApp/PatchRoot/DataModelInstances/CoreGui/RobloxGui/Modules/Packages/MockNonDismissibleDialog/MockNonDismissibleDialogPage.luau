local MockNonDismissibleDialog = script:FindFirstAncestor("MockNonDismissibleDialog")
local Parent = MockNonDismissibleDialog.Parent

return require(Parent.PageRuntime.routePage)(require(MockNonDismissibleDialog.Generated.MockNonDismissibleDialogDefinition), {
	viewModel = require(MockNonDismissibleDialog.MockNonDismissibleDialogViewModel),
	view = {
		react = function()
			-- upvalues: MockNonDismissibleDialog (copy)
			return require(MockNonDismissibleDialog.View.React.MockNonDismissibleDialogView)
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