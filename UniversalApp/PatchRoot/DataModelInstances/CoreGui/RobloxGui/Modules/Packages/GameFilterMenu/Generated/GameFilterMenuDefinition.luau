local _ = script:FindFirstAncestor("GameFilterMenu").Parent

return table.freeze({
	name = "GameFilterMenu",
	route = "GameFilterMenuPeekView",
	layout = { composition = "none", content = "scroll" }
})