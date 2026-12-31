local _ = require(script:FindFirstAncestor("ProfilePlatform").Components.ProfileTemplateSection.Types)

return {
	robloxComponentType = "ProfileFavoritesCarousel",
	getInputData = require(script.Parent.Experiences).getInputData
}