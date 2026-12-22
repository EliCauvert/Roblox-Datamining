return table.freeze({
	containers = {
		{
			screen = "HomeContainer",
			subtabs = { "Home", "Games", "DebugSettings" }
		},
		{
			screen = "SearchResultsContainer",
			subtabs = { "SearchPage", "SearchGamesPage", "SearchPeoplePage" },
			routeParameters = {
				gamesSearchUuid = "sample",
				globalSessionId = "sample",
				playersSearchUuid = "sample",
				searchKeyword = "sample",
				searchUuid = "sample",
				topResultsSearchUuid = "sample"
			}
		}
	}
})