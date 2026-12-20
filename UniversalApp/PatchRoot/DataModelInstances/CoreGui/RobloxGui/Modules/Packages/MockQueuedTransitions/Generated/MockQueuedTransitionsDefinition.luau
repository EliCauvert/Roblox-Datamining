local _ = script:FindFirstAncestor("MockQueuedTransitions").Parent

return table.freeze({
	name = "MockQueuedTransitions",
	route = "MockQueuedTransitions",
	titleKey = "LuaAppsNext.MockQueuedTransitions.Title",
	layout = { composition = "discovery", content = "scroll" }
})