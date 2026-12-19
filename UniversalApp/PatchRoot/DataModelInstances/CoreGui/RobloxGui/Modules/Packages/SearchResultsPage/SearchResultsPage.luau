local SearchResultsPage = script:FindFirstAncestor("SearchResultsPage")
local Parent = SearchResultsPage.Parent

return require(Parent.SduiPage.routeSduiPage)(require(SearchResultsPage.Generated.SearchResultsPageDefinition), {
	viewModel = require(Parent.PageRuntime.emptyViewModel),
	extensions = require(SearchResultsPage.SearchResultsPagePageExtensions),
	runtime = {
		react = function()
			-- upvalues: Parent (copy)
			return require(Parent.SduiPage.View.React.sduiPageRuntimeReact)
		end
	}
})