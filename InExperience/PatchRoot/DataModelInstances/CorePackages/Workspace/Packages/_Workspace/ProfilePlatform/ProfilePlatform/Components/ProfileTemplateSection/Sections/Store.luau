local _ = require(script:FindFirstAncestor("ProfilePlatform").Components.ProfileTemplateSection.Types)
local CollectionsModule = require(script.Parent.Collections)

return {
	robloxComponentType = "ProfileStoreCarousel",
	getInputData = function(p1)
		-- upvalues: CollectionsModule (copy)
		local InputData = CollectionsModule.getInputData(p1)
		
		if InputData then
			InputData.creator_name = p1.name
		end
		return InputData
	end,
	loadData = CollectionsModule.loadData
}