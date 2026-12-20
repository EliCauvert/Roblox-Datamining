local Components = script:FindFirstAncestor("Components")
local HeaderBar = Components.HeaderBar

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "HeaderBar" }, {
	viewModel = require(HeaderBar.HeaderBarViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: HeaderBar (copy)
			return require(HeaderBar.View.React.HeaderBarView)
		end
	}
})