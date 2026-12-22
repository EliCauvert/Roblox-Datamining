local SearchResultsContainer = script:FindFirstAncestor("SearchResultsContainer")
local Parent = SearchResultsContainer.Parent

return require(Parent.PageRuntime.routePage)(require(SearchResultsContainer.Generated.SearchResultsContainerDefinition), {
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
}, {
	subtabRow = function()
		-- upvalues: Parent (copy)
		return require(Parent.ViewSwitcher.subtabRow)
	end
})