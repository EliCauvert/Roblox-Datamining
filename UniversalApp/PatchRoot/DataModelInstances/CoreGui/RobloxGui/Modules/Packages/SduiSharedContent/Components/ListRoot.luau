local Components = script:FindFirstAncestor("Components")
local ListRoot = Components.ListRoot

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "ListRoot" }, {
	viewModel = require(ListRoot.ListRootViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: ListRoot (copy)
			return require(ListRoot.View.React.ListRootView)
		end
	}
})