local Components = script:FindFirstAncestor("Components")
local ViewSwitcher = Components.ViewSwitcher

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "ViewSwitcher" }, {
	viewModel = require(ViewSwitcher.ViewSwitcherViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: ViewSwitcher (copy)
			return require(ViewSwitcher.View.React.ViewSwitcherView)
		end
	}
})