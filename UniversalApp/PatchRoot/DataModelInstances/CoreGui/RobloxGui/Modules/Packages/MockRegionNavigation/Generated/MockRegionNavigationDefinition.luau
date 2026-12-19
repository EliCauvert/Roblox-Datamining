local _ = script:FindFirstAncestor("MockRegionNavigation").Parent

return table.freeze({
	name = "MockRegionNavigation",
	route = "MockRegionNavigation",
	titleKey = "LuaAppsNext.MockRegionNavigation.Title",
	layout = { composition = "discovery", content = "scroll" }
})