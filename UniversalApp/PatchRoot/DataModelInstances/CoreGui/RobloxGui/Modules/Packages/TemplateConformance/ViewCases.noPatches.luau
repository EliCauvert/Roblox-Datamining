return table.freeze({
	containers = {
		{ screen = "HomeContainer", subtabs = { "Home", "Games" } },
		{
			screen = "SearchResultsContainer",
			subtabs = { "SearchPage", "SearchGamesPage", "SearchPeoplePage" },
			routeParameters = {
				globalSessionId = "sample",
				searchKeyword = "sample",
				searchUuid = "sample"
			}
		}
	}
})