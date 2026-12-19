local _ = script:FindFirstAncestor("MockPageDiscovery").Parent

return table.freeze({
	name = "MockPageDiscovery",
	route = "MockPageDiscovery",
	titleKey = "LuaAppsNext.MockPageDiscovery.Title",
	layout = { composition = "discovery", content = "scroll" },
	mountExposures = { { kind = "user", layer = "Dev.MockPageDiscovery" } }
})