local Components = script:FindFirstAncestor("Components")
local FocusNavActions = Components.FocusNavActions

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "FocusNavActions" }, {
	viewModel = require(FocusNavActions.FocusNavActionsViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: FocusNavActions (copy)
			return require(FocusNavActions.View.React.FocusNavActionsView)
		end
	}
})