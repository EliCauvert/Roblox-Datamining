local Components = script:FindFirstAncestor("Components")
local NavigationRail = Components.NavigationRail

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "NavigationRail" }, {
	viewModel = require(NavigationRail.NavigationRailViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: NavigationRail (copy)
			return require(NavigationRail.View.React.NavigationRailView)
		end
	}
})