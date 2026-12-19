local _ = script:FindFirstAncestor("MockAsyncFocus").Parent

return table.freeze({
	name = "MockAsyncFocus",
	route = "MockAsyncFocus",
	titleKey = "LuaAppsNext.MockAsyncFocus.Title",
	layout = { composition = "discovery", content = "scroll" }
})