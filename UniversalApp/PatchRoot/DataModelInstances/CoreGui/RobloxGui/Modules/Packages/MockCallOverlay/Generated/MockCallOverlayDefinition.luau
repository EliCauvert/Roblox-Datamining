local _ = script:FindFirstAncestor("MockCallOverlay").Parent

return table.freeze({
	name = "MockCallOverlay",
	route = "MockCallOverlay",
	titleKey = "LuaAppsNext.MockCallOverlay.Title",
	layout = { composition = "discovery", content = "scroll" }
})