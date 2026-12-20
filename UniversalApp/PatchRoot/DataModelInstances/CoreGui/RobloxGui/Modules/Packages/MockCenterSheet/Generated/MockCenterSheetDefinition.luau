local _ = script:FindFirstAncestor("MockCenterSheet").Parent

return table.freeze({
	name = "MockCenterSheet",
	route = "MockCenterSheet",
	titleKey = "LuaAppsNext.MockCenterSheet.Title",
	layout = { composition = "none", content = "scroll" }
})