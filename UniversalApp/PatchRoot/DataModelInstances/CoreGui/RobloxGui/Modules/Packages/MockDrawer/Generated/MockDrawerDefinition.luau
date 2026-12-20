local _ = script:FindFirstAncestor("MockDrawer").Parent

return table.freeze({
	name = "MockDrawer",
	route = "MockDrawer",
	titleKey = "LuaAppsNext.MockDrawer.Title",
	layout = { composition = "discovery", content = "scroll" }
})