local _ = require(script:FindFirstAncestor("ProfilePlatform").Components.ProfileTemplateSection.Types)
local CollectionsModule = require(script.Parent.Collections)

return {
	robloxComponentType = "ProfileCurrentlyWearingCarousel",
	getInputData = CollectionsModule.getInputData,
	loadData = CollectionsModule.loadData
}