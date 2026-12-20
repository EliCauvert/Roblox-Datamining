local _ = script:FindFirstAncestor("DebugSettings").Parent

return table.freeze({
	name = "DebugSettings",
	route = "DebugSettings",
	titleKey = "LuaAppsNext.DebugSettings.Title",
	layout = { composition = "detail", content = "scroll" }
})