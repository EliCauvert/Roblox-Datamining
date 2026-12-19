local ChartsSortDetail = script:FindFirstAncestor("ChartsSortDetail")
local Parent = ChartsSortDetail.Parent

return require(Parent.SduiPage.routeSduiPage)(require(ChartsSortDetail.Generated.ChartsSortDetailDefinition), {
	viewModel = require(ChartsSortDetail.ChartsSortDetailViewModel),
	extensions = require(ChartsSortDetail.ChartsSortDetailPageExtensions),
	runtime = {
		react = function()
			-- upvalues: Parent (copy)
			return require(Parent.SduiPage.View.React.sduiPageRuntimeReact)
		end
	}
})