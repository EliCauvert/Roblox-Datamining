-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ConstantsModule = require(script:FindFirstAncestor("AvatarExperienceCommon").Constants)

return function(p1)
	-- upvalues: ConstantsModule (copy)
	local OutfitTryOn = p1.AvatarExperience.AvatarScene.OutfitTryOn
	local OutfitInfos = p1.AvatarExperience.AvatarEditor.OutfitInfos
	local OutfitIdMap = OutfitTryOn.OutfitIdMap
	
	for _, TryOnItem in OutfitTryOn.TryOnItems do
		if OutfitIdMap and TryOnItem.itemType == "Bundle" and TryOnItem.itemSubType == ConstantsModule.BODY_BUNDLE_TYPE_ID and TryOnItem.receivedBundleInfo then
			local OutfitId = OutfitIdMap[TryOnItem.itemId]
			local OutfitInfo = if OutfitId then OutfitInfos[OutfitId] else nil
			
			return if OutfitInfo then OutfitInfo.bodyColor3s else nil
		end
	end
	return nil
end