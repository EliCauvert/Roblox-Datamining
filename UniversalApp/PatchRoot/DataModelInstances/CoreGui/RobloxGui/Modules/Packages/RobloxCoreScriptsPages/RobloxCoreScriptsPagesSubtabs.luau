return table.freeze({
	enabledById = function(p1, _)
		return table.freeze({
			SearchResultsContainer = {
				top = p1.SearchResultsContainer.top,
				games = p1.SearchResultsContainer.games,
				people = p1.SearchResultsContainer.people
			}
		})
	end,
	noPatches = table.freeze({})
})