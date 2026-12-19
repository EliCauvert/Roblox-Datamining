local SearchPeoplePage = script:FindFirstAncestor("SearchPeoplePage")
local Parent = SearchPeoplePage.Parent

return require(Parent.PageRuntime.routePage)(require(SearchPeoplePage.Generated.SearchPeoplePageDefinition), {
	viewModel = require(Parent.PageRuntime.emptyViewModel),
	view = {
		react = function()
			-- upvalues: Parent (copy)
			return require(Parent.PageRuntime.View.React.blankView)
		end
	},
	runtime = {
		react = function()
			-- upvalues: Parent (copy)
			return require(Parent.PageRuntime.View.React.pageRuntimeReact)
		end
	},
	extensions = {}
})