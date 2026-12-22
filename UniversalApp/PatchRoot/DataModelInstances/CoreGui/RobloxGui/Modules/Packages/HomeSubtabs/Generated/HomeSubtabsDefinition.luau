local _ = script:FindFirstAncestor("HomeSubtabs").Parent

return table.freeze({
	name = "HomeSubtabs",
	route = "HomeContainer",
	titleKey = "CommonUI.Features.Label.Home",
	layout = { composition = "discovery", content = "scroll" }
})