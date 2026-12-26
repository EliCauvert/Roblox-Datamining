-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AvatarScreen = require(script:FindFirstAncestor("AvatarExperienceProfilePictureEditor").Parent.AvatarExperienceNavigation).Enums.AvatarScreen

return {
	resolve = function(p1)
		if not p1.getParam then
			return nil, nil
		end
		local EntryOriginParam = p1.getParam("entryOrigin")
		
		if EntryOriginParam and EntryOriginParam.screenName then
			return EntryOriginParam.screenName, EntryOriginParam.screenParams
		else
			return p1.getParam("prevNavPage"), nil
		end
	end,
	park = function(p1, AvatarExperienceLandingPage)
		-- upvalues: AvatarScreen (copy)
		if p1.navigate ~= nil then
			p1.navigate(if AvatarExperienceLandingPage == AvatarScreen.AvatarExperienceLandingPage then AvatarScreen.AvatarExperienceLandingPage else AvatarScreen.Catalog)
		end
	end
}