local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local DataHydrationModule = require(ProfilePlatform.Parent.DataHydration)
local _ = require(ProfilePlatform.Components.ProfileTemplateSection.Types)
local FStringExperiencesOnProfileIxpLayerModule = require(ProfilePlatform.Flags.FStringExperiencesOnProfileIxpLayer)

return {
	robloxComponentType = "ProfileExperiencesCarousel",
	getInputData = function(p1)
		-- upvalues: DataHydrationModule (copy)
		local Experiences = if typeof(p1) == "table" then p1.experiences else nil
		
		if typeof(Experiences) ~= "table" then
			return nil
		end
		local Experiences1 = {}
		local List = {}
		
		for _, experience in Experiences do
			if experience.universeId then
				local Text = tostring(experience.universeId)
				table.insert(Experiences1, { universe_id = Text })
				table.insert(List, Text)
			end
		end
		if #Experiences1 == 0 then
			return nil
		else
			DataHydrationModule.Game.getGameInfoStore(false).getAndFetchGameInfos(List)
			DataHydrationModule.Game.getVotesStore(false).getAndFetchVotes(List)
			
			return { experiences = Experiences1 }
		end
	end,
	ixpLayer = if require(ProfilePlatform.Flags.FFlagExperiencesOnProfileIxpEnabled) then FStringExperiencesOnProfileIxpLayerModule else nil
}