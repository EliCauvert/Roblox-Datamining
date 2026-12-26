-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local AvatarExperienceFlagsModule = require(Parent.AvatarExperienceFlags)
local AvatarExperienceFormValidationModule = require(Parent.AvatarExperienceFormValidation)

return (AvatarExperienceFormValidationModule.buildFormValidator({
	AvatarExperienceFormValidationModule.Validators.isNotNull,
	AvatarExperienceFormValidationModule.Validators.String.buildIsShorterThanOrEqualTo(AvatarExperienceFlagsModule.FIntAXOutfitNameMaxLength),
	AvatarExperienceFormValidationModule.Validators.String.isNotWhitespace
}))