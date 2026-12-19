local _ = script:FindFirstAncestor("Moments").Parent

return table.freeze({
	name = "Moments",
	route = "Moments",
	titleKey = "CommonUI.Features.Label.Moments",
	layout = { composition = "discovery", content = "scroll" }
})