-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local LookType = require(script:FindFirstAncestor("AvatarExperienceCommon").Constants).LOOK_TYPE

return function(p1)
	-- upvalues: LookType (copy)
	return if p1.AvatarExperience.AvatarScene.OutfitTryOn.LastToggledLookType == LookType.Makeup then p1.AvatarExperience.AvatarScene.OutfitTryOn.MakeupLookId else p1.AvatarExperience.AvatarScene.OutfitTryOn.LookId
end