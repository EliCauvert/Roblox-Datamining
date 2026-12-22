local Components = script:FindFirstAncestor("Components")
local FilterMenuContent = Components.FilterMenuContent

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "FilterMenuContent" }, {
	viewModel = require(FilterMenuContent.FilterMenuContentViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: FilterMenuContent (copy)
			return require(FilterMenuContent.View.React.FilterMenuContentView)
		end
	}
})