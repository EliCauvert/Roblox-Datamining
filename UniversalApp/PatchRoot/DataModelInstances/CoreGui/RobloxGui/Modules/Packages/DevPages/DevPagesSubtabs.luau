return table.freeze({
	enabledById = function(p1, _)
		return table.freeze({
			MockSubtabs = {
				mockViewSwitching = p1.MockSubtabs.mockViewSwitching,
				mockViewSwitchingPeer = p1.MockSubtabs.mockViewSwitchingPeer
			},
			SearchResultsContainer = {
				top = p1.SearchResultsContainer.top,
				games = p1.SearchResultsContainer.games,
				people = p1.SearchResultsContainer.people
			}
		})
	end,
	noPatches = table.freeze({})
})