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