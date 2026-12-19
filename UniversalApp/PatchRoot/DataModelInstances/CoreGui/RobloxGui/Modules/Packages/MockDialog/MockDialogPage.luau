local MockDialog = script:FindFirstAncestor("MockDialog")
local Parent = MockDialog.Parent

return require(Parent.PageRuntime.routePage)(require(MockDialog.Generated.MockDialogDefinition), {
	viewModel = require(MockDialog.MockDialogViewModel),
	view = {
		react = function()
			-- upvalues: MockDialog (copy)
			return require(MockDialog.View.React.MockDialogView)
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