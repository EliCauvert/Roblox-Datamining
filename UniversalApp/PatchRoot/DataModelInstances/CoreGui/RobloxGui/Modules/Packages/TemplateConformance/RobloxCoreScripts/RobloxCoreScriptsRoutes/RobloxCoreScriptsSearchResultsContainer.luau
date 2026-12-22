return table.freeze({
	{
		route = "SearchResultsContainer",
		open = "push",
		topBarBack = true,
		leadingAction = "back",
		headerActions = { "search", "buyRobux", "notifications" },
		routeParameters = {
			gamesSearchUuid = "sample",
			globalSessionId = "sample",
			playersSearchUuid = "sample",
			searchKeyword = "sample",
			searchUuid = "sample",
			topResultsSearchUuid = "sample"
		}
	}
})