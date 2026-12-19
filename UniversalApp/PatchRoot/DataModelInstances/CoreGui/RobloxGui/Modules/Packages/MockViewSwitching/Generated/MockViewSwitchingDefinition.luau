local _ = script:FindFirstAncestor("MockViewSwitching").Parent

return table.freeze({
	name = "MockViewSwitching",
	route = "MockViewSwitching",
	titleKey = "LuaAppsNext.MockViewSwitching.Title",
	layout = { composition = "discovery", content = "scroll" }
})