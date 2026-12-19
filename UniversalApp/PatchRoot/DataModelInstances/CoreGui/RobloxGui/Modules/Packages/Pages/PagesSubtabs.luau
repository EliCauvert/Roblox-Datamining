return table.freeze({
	enabledById = function(p1, p2)
		return table.freeze({
			HomeContainer = {
				home = p1.HomeContainer.home,
				charts = p1.HomeContainer.charts,
				debug = p2.HomeDebugSubtab()
			},
			SearchResultsContainer = {
				top = p1.SearchResultsContainer.top,
				games = p1.SearchResultsContainer.games,
				people = p1.SearchResultsContainer.people
			}
		})
	end
})