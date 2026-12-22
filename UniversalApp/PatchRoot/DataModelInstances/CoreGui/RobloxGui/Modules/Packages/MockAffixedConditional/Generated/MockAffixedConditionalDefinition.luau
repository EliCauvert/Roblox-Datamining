local _ = script:FindFirstAncestor("MockAffixedConditional").Parent

return table.freeze({
	name = "MockAffixedConditional",
	route = "MockAffixedConditional",
	titleKey = "LuaAppsNext.MockAffixedConditional.Title",
	layout = { composition = "discovery", content = "scroll" }
})