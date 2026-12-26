-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local FFlagAvatarWorkshopDisableExperienceAvatarClassificationModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopDisableExperienceAvatarClassification)
local _ = require(AvatarWorkshop.Stores.Creators.createExperienceAvatarSupportStore)

return function(p1)
	-- upvalues: FFlagAvatarWorkshopDisableExperienceAvatarClassificationModule (copy)
	return if p1 and FFlagAvatarWorkshopDisableExperienceAvatarClassificationModule then {
		supportType = p1.supportType,
		forcedRigType = p1.forcedRigType
	} else p1
end