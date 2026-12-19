local _ = script:FindFirstAncestor("MockGlobalPage").Parent

return table.freeze({
	name = "MockGlobalPage",
	route = "MockGlobalPage",
	titleKey = "LuaAppsNext.MockGlobalPage.Title",
	layout = { composition = "discovery", content = "scroll" }
})