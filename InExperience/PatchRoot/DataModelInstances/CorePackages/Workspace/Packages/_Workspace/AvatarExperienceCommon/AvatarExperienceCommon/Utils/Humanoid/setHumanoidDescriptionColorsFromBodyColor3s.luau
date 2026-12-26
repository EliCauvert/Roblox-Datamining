-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local BodyPartForSkinColoringIdToHumanoidDescription = require(script:FindFirstAncestor("AvatarExperienceCommon").Constants).BODY_PART_FOR_SKIN_COLORING_ID_TO_HUMANOID_DESCRIPTION

return function(p1, List)
	-- upvalues: BodyPartForSkinColoringIdToHumanoidDescription (copy)
	if List then
		for i, Value in List do
			p1[BodyPartForSkinColoringIdToHumanoidDescription[i]] = Value
		end
	end
end