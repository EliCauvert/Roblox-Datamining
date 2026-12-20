local Components = script:FindFirstAncestor("Components")
local NavigationBar = Components.NavigationBar

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "NavigationBar" }, {
	viewModel = require(NavigationBar.NavigationBarViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: NavigationBar (copy)
			return require(NavigationBar.View.React.NavigationBarView)
		end
	}
})