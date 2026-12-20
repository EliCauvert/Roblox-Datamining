local Components = script:FindFirstAncestor("Components")
local SduiDialog = Components.SduiDialog

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "SduiDialog" }, {
	viewModel = require(SduiDialog.SduiDialogViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: SduiDialog (copy)
			return require(SduiDialog.View.React.SduiDialogView)
		end
	}
})