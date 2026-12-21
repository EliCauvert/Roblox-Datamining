local SearchPeoplePage = script:FindFirstAncestor("SearchPeoplePage")
local Parent = SearchPeoplePage.Parent

return require(Parent.SduiPage.routeSduiPage)(require(SearchPeoplePage.Generated.SearchPeoplePageDefinition), {
	viewModel = require(Parent.PageRuntime.emptyViewModel),
	extensions = require(SearchPeoplePage.SearchPeoplePagePageExtensions),
	runtime = {
		react = function()
			-- upvalues: Parent (copy)
			return require(Parent.SduiPage.View.React.sduiPageRuntimeReact)
		end
	}
})