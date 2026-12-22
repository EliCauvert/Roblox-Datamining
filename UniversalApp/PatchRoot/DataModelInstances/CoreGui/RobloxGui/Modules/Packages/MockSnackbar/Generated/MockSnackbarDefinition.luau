local _ = script:FindFirstAncestor("MockSnackbar").Parent

return table.freeze({
	name = "MockSnackbar",
	route = "MockSnackbar",
	titleKey = "LuaAppsNext.MockSnackbar.Title",
	layout = { composition = "discovery", content = "scroll" }
})