-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local DataHydrationModule = require(ProfilePlatform.Parent.DataHydration)
local _ = require(ProfilePlatform.Components.ProfileTemplateSection.Types)

return {
	robloxComponentType = "ProfileFavoritesCarousel",
	getInputData = function(p1)
		-- upvalues: DataHydrationModule (copy)
		local Experiences = if typeof(p1) == "table" then p1.experiences else nil
		
		if typeof(Experiences) ~= "table" then
			return nil
		end
		local Experiences1 = {}
		local Universe_ids = {}
		
		for _, Experience in Experiences do
			if Experience.universeId then
				local Text = tostring(Experience.universeId)
				table.insert(Experiences1, { universe_id = Text })
				table.insert(Universe_ids, Text)
			end
		end
		if #Experiences1 == 0 then
			return nil
		else
			DataHydrationModule.Game.getGameInfoStore(false).getAndFetchGameInfos(Universe_ids)
			DataHydrationModule.Game.getVotesStore(false).getAndFetchVotes(Universe_ids)
			
			return { experiences = Experiences1 }
		end
	end
}