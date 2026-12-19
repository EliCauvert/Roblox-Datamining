return table.freeze({
	{
		route = "GamesList",
		open = "push",
		topBarBack = true,
		leadingAction = "back",
		headerActions = { "search", "buyRobux", "notifications" },
		routeParameters = { sortId = "sample" }
	}
})