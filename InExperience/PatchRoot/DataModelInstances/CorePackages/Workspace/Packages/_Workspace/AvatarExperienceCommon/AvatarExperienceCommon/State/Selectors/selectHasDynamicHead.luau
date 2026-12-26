-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local DynamicHead = require(script:FindFirstAncestor("AvatarExperienceCommon").Constants).ASSET_TYPE_NAME_TO_ID_STRING.DynamicHead

return function(p1): boolean
	-- upvalues: DynamicHead (copy)
	local EquippedAssets = p1.AvatarExperience.AvatarEditor.Character.EquippedAssets
	
	if not EquippedAssets then
		return false
	end
	local EquippedAsset = EquippedAssets[DynamicHead]
	
	if EquippedAsset then
		for _ in EquippedAsset do
			return true
		end
	end
	local TryOnItems = p1.AvatarExperience.AvatarScene.OutfitTryOn and p1.AvatarExperience.AvatarScene.OutfitTryOn.TryOnItems
	
	if TryOnItems then
		for _, TryOnItem in TryOnItems do
			if TryOnItem.assetType == DynamicHead then
				return true
			end
		end
	end
	return false
end