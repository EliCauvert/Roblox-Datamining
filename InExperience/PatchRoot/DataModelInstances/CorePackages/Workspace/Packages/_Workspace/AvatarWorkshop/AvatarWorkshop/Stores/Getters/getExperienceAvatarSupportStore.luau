local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local CreateExperienceAvatarSupportStoreModule = require(AvatarWorkshop.Stores.Creators.createExperienceAvatarSupportStore)

return require(AvatarWorkshop.Parent.Signals).createComputed(function()
	-- upvalues: CreateExperienceAvatarSupportStoreModule (copy)
	return CreateExperienceAvatarSupportStoreModule()
end)