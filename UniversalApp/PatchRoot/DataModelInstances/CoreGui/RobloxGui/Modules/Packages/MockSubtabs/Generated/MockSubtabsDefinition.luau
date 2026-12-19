local _ = script:FindFirstAncestor("MockSubtabs").Parent

return table.freeze({
	name = "MockSubtabs",
	route = "MockSubtabs",
	titleKey = "LuaAppsNext.MockSubtabs.Title",
	layout = { composition = "discovery", content = "scroll" }
})