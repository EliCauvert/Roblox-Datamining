local _ = script:FindFirstAncestor("GameDetails").Parent

return table.freeze({
	name = "GameDetails",
	route = "ExperienceDetail",
	layout = { composition = "discovery", content = "scroll" }
})