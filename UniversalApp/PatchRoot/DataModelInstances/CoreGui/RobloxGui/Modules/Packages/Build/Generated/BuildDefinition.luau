local _ = script:FindFirstAncestor("Build").Parent

return table.freeze({
	name = "Build",
	route = "Build",
	titleKey = "CommonUI.Features.NavBar.Build",
	layout = { composition = "discovery", content = "scroll" }
})