local _ = script:FindFirstAncestor("MockPersistentPanel").Parent

return table.freeze({
	name = "MockPersistentPanel",
	route = "MockPersistentPanel",
	titleKey = "LuaAppsNext.MockPersistentPanel.Title",
	layout = { composition = "discovery", content = "scroll" }
})