local _ = script:FindFirstAncestor("Home").Parent

return table.freeze({
	name = "Home",
	route = "Home",
	titleKey = "CommonUI.Features.Label.Home",
	layout = { composition = "discovery", content = "scroll" }
})