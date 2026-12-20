local PlayButtonUpsellDialog = script:FindFirstAncestor("PlayButtonUpsellDialog")
local Parent = PlayButtonUpsellDialog.Parent

return require(Parent.PageRuntime.routePage)(require(PlayButtonUpsellDialog.Generated.PlayButtonUpsellDialogDefinition), {
	viewModel = require(PlayButtonUpsellDialog.ViewModel.PlayButtonUpsellDialogViewModel),
	view = {
		react = function()
			-- upvalues: PlayButtonUpsellDialog (copy)
			return require(PlayButtonUpsellDialog.View.React.PlayButtonUpsellDialogView)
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