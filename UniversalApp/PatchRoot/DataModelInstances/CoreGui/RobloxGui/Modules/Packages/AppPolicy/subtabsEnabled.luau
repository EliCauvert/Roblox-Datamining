local _ = script:FindFirstAncestor("AppPolicy").Parent

return function(p1)
	return {
		HomeContainer = {
			home = true,
			charts = not p1.FFlagEnableIsChartsInSubTab or not p1.FFlagSubTabHideChartsForNonArgo and not p1.FFlagEnableChartsInFlyout
		},
		SearchResultsContainer = { top = true, games = true, people = true }
	}
end