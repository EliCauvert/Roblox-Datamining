local _ = script:FindFirstAncestor("ProfilePeek").Parent

return table.freeze({
	name = "ProfilePeek",
	route = "ProfilePlatform",
	layout = { composition = "none", content = "scroll" }
})