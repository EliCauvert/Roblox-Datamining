local _ = script:FindFirstAncestor("AvatarExperienceRoot").Parent

return table.freeze({
	name = "AvatarExperienceRoot",
	route = "AvatarExperienceRoot",
	titleKey = "CommonUI.Features.Label.Me",
	layout = { composition = "discovery", content = "scroll" }
})