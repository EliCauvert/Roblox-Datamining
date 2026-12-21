local SearchGamesPage = script:FindFirstAncestor("SearchGamesPage")
local Parent = SearchGamesPage.Parent

return require(Parent.SduiPage.routeSduiPage)(require(SearchGamesPage.Generated.SearchGamesPageDefinition), {
	viewModel = require(Parent.PageRuntime.emptyViewModel),
	extensions = require(SearchGamesPage.SearchGamesPagePageExtensions),
	runtime = {
		react = function()
			-- upvalues: Parent (copy)
			return require(Parent.SduiPage.View.React.sduiPageRuntimeReact)
		end
	}
})