local Components = script:FindFirstAncestor("Components")
local ActionBar = Components.ActionBar

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "ActionBar" }, {
	viewModel = require(ActionBar.ActionBarViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: ActionBar (copy)
			return require(ActionBar.View.React.ActionBarView)
		end
	}
})