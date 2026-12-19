local _ = script:FindFirstAncestor("MockNotification").Parent

return table.freeze({
	name = "MockNotification",
	route = "MockNotification",
	titleKey = "LuaAppsNext.MockNotification.Title",
	layout = { composition = "discovery", content = "scroll" }
})