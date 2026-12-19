local _ = script:FindFirstAncestor("MockAffixedPersistent").Parent

return table.freeze({
	name = "MockAffixedPersistent",
	route = "MockAffixedPersistent",
	titleKey = "LuaAppsNext.MockAffixedPersistent.Title",
	layout = { composition = "discovery", content = "scroll" }
})