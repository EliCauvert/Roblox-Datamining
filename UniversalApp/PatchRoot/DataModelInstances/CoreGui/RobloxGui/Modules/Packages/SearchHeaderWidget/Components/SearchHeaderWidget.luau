local Components = script:FindFirstAncestor("Components")
local SearchHeaderWidget = Components.SearchHeaderWidget

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "SearchHeaderWidget" }, {
	viewModel = require(SearchHeaderWidget.SearchHeaderWidgetViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: SearchHeaderWidget (copy)
			return require(SearchHeaderWidget.View.React.SearchHeaderWidgetView)
		end
	}
})