local SearchGamesPage = script:FindFirstAncestor("SearchGamesPage")
local Parent = SearchGamesPage.Parent

return require(Parent.PageRuntime.routePage)(require(SearchGamesPage.Generated.SearchGamesPageDefinition), {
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