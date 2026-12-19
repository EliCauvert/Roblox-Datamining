local _ = script:FindFirstAncestor("SearchResultsPage")

return {
	dataKey = function(p1): string
		return `SearchPage-{p1.searchUuid}`
	end
}