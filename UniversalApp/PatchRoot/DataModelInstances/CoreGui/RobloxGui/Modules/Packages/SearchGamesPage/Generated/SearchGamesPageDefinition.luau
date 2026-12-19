local _ = script:FindFirstAncestor("SearchGamesPage").Parent

return table.freeze({
	name = "SearchGamesPage",
	route = "SearchPage",
	layout = { composition = "discovery", content = "scroll" }
})