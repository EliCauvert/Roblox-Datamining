local _ = script:FindFirstAncestor("SearchResultsContainer").Parent

return table.freeze({
	name = "SearchResultsContainer",
	route = "SearchResultsContainer",
	titleKey = "CommonUI.Features.Label.ControllerBar.Search",
	layout = { composition = "discovery", content = "scroll" }
})