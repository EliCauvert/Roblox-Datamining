local _ = script:FindFirstAncestor("MockViewSwitchingPeer").Parent

return table.freeze({
	name = "MockViewSwitchingPeer",
	route = "MockViewSwitchingPeer",
	titleKey = "LuaAppsNext.MockViewSwitchingPeer.Title",
	layout = { composition = "discovery", content = "scroll" }
})