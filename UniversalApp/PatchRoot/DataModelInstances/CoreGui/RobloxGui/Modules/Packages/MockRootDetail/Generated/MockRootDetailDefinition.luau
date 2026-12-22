local _ = script:FindFirstAncestor("MockRootDetail").Parent

return table.freeze({
	name = "MockRootDetail",
	route = "MockRootDetail",
	titleKey = "LuaAppsNext.MockRootDetail.Title",
	layout = { composition = "detail", content = "scroll" }
})