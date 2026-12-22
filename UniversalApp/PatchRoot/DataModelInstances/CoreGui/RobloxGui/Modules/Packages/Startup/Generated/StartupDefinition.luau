local _ = script:FindFirstAncestor("Startup").Parent

return table.freeze({
	name = "Startup",
	route = "Startup",
	titleKey = "CommonUI.Features.Label.Startup",
	layout = { composition = "discovery", content = "scroll" }
})