local _ = script:FindFirstAncestor("MockRootDiscovery").Parent

return table.freeze({
	name = "MockRootDiscovery",
	route = "MockRootDiscovery",
	titleKey = "LuaAppsNext.MockRootDiscovery.Title",
	data = {
		request = require(script.Parent.MockRootDiscoveryRequests).definitions.GetGreeting
	},
	layout = { composition = "discovery", content = "scroll" }
})