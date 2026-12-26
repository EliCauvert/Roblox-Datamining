-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local ItemTypeEnum = require(AvatarExperienceCommon.Parent.AvatarExperienceModel).Enums.ItemTypeEnum
local ConstantsModule = require(AvatarExperienceCommon.Constants)

local function getBodiesInTryOns(TryOnItems)
	-- upvalues: ItemTypeEnum (copy), ConstantsModule (copy)
	local ItemIds = {}
	
	for _, TryOnItem in TryOnItems do
		if TryOnItem.itemType == ItemTypeEnum.Bundle and TryOnItem.itemSubType == ConstantsModule.BODY_BUNDLE_TYPE_ID then
			table.insert(ItemIds, TryOnItem.itemId)
		end
	end
	return ItemIds
end

return function(p1)
	-- upvalues: getBodiesInTryOns (copy)
	local OutfitTryOn = p1.AvatarExperience.AvatarScene.OutfitTryOn
	
	return if OutfitTryOn and OutfitTryOn.TryOnItems then getBodiesInTryOns(OutfitTryOn.TryOnItems) else {}
end