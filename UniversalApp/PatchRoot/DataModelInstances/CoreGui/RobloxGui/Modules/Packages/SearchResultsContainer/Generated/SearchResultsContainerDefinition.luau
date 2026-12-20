local _ = script:FindFirstAncestor("SearchResultsContainer").Parent

return table.freeze({
	name = "SearchResultsContainer",
	route = "SearchResultsContainer",
	layout = { composition = "discovery", content = "scroll" }
})