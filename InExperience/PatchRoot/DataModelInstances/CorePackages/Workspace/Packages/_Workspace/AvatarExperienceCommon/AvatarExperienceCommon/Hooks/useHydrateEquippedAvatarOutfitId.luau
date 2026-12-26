-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local ReactModule = require(AvatarExperienceCommon.Parent.React)
local GetEquippedAvatarOutfitIdStoreModule = require(AvatarExperienceCommon.Stores.EquippedAvatarOutfitIdStore.getEquippedAvatarOutfitIdStore)

return function()
	-- upvalues: GetEquippedAvatarOutfitIdStoreModule (copy), ReactModule (copy)
	local EquippedAvatarOutfitIdStoreModule = GetEquippedAvatarOutfitIdStoreModule(false)
	ReactModule.useEffect(function()
		-- upvalues: EquippedAvatarOutfitIdStoreModule (copy)
		EquippedAvatarOutfitIdStoreModule.fetchCurrentlyWearingSavedOutfitId()
	end, { EquippedAvatarOutfitIdStoreModule })
end