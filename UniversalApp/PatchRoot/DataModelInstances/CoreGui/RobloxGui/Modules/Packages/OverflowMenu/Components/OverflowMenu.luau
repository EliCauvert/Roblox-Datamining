local Components = script:FindFirstAncestor("Components")
local OverflowMenu = Components.OverflowMenu

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "OverflowMenu" }, {
	viewModel = require(OverflowMenu.OverflowMenuViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: OverflowMenu (copy)
			return require(OverflowMenu.View.React.OverflowMenuView)
		end
	}
})