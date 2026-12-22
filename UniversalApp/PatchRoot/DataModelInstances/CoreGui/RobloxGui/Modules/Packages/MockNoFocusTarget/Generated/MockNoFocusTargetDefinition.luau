local _ = script:FindFirstAncestor("MockNoFocusTarget").Parent

return table.freeze({
	name = "MockNoFocusTarget",
	route = "MockNoFocusTarget",
	titleKey = "LuaAppsNext.MockNoFocusTarget.Title",
	layout = { composition = "detail", content = "scroll" }
})