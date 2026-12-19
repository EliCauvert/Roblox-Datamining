local _ = script:FindFirstAncestor("MockBottomSheet").Parent

return table.freeze({
	name = "MockBottomSheet",
	route = "MockBottomSheet",
	titleKey = "LuaAppsNext.MockBottomSheet.Title",
	layout = { composition = "none", content = "scroll" }
})