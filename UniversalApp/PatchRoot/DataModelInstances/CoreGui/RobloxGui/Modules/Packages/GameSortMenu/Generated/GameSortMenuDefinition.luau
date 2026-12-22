local _ = script:FindFirstAncestor("GameSortMenu").Parent

return table.freeze({
	name = "GameSortMenu",
	route = "GameSortMenuPeek",
	layout = { composition = "none", content = "scroll" }
})