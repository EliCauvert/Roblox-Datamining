-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local AvatarExperienceModelModule = require(AvatarExperienceCommon.Parent.AvatarExperienceModel)
local FFlagAXTryOnBackgroundRespectsSelection = require(AvatarExperienceCommon.Parent.AvatarExperienceFlags).FFlagAXTryOnBackgroundRespectsSelection
local ItemTypeEnum = AvatarExperienceModelModule.Enums.ItemTypeEnum
local AvatarBackground = require(AvatarExperienceCommon.Constants).ASSET_TYPE_NAME_TO_ID_STRING.AvatarBackground

return function(p1): number?
	-- upvalues: FFlagAXTryOnBackgroundRespectsSelection (copy), ItemTypeEnum (copy), AvatarBackground (copy)
	local AvatarExperience = p1 and p1.AvatarExperience or p1
	local AvatarScene = AvatarExperience and AvatarExperience.AvatarScene
	local TryOnItems = AvatarScene and (AvatarScene.OutfitTryOn and AvatarScene.OutfitTryOn.TryOnItems)
	
	if not TryOnItems then
		return nil
	end
	local Number = nil
	for _, TryOnItem in TryOnItems do
		if not TryOnItem.isUnequipped and (not FFlagAXTryOnBackgroundRespectsSelection or TryOnItem.selectedInTryOnManager ~= false or TryOnItem.lookId == nil) and (TryOnItem.itemType == ItemTypeEnum.Asset and TryOnItem.itemSubType == AvatarBackground) then
			Number = tonumber(TryOnItem.itemId)
			
			if Number then
				return Number
			end
		end
	end
	return nil
end