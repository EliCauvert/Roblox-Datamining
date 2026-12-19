local _ = script:FindFirstAncestor("SearchPeoplePage").Parent

return table.freeze({
	name = "SearchPeoplePage",
	route = "SearchPage",
	layout = { composition = "discovery", content = "scroll" }
})