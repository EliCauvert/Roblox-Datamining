local _ = script:FindFirstAncestor("MockPromotedScreen").Parent

return table.freeze({
	name = "MockPromotedScreen",
	route = "MockPromotedScreen",
	titleKey = "LuaAppsNext.MockPromotedScreen.Title",
	layout = { composition = "detail", content = "scroll" }
})