local _ = script:FindFirstAncestor("MockContextualScreen").Parent

return table.freeze({
	name = "MockContextualScreen",
	route = "MockContextualScreen",
	titleKey = "LuaAppsNext.MockContextualScreen.Title",
	layout = { composition = "detail", content = "scroll" }
})