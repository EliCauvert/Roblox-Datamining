local _ = script:FindFirstAncestor("Landing").Parent

return table.freeze({
	name = "Landing",
	route = "Landing",
	titleKey = "CommonUI.Features.Label.Startup",
	layout = { composition = "discovery", content = "scroll" }
})