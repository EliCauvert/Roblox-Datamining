-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local AvatarExperienceFlagsModule = require(AvatarExperienceCommon.Parent.AvatarExperienceFlags)
local FFlagAXOutfitSaveSkipUnownedTryOnBackground = AvatarExperienceFlagsModule.FFlagAXOutfitSaveSkipUnownedTryOnBackground
local FFlagAXTryOnBackgroundRespectsSelection = AvatarExperienceFlagsModule.FFlagAXTryOnBackgroundRespectsSelection
local AvatarBackground = require(AvatarExperienceCommon.Constants).ASSET_TYPE_NAME_TO_ID_STRING.AvatarBackground
local NoBackgroundAssetId = require(script.Parent.constants).NO_BACKGROUND_ASSET_ID
local SelectTryOnBackgroundIdModule = require(script.Parent.selectTryOnBackgroundId)

local function scanTryOnForBackground(TryOnItems): number?
	-- upvalues: AvatarBackground (copy)
	if not TryOnItems then
		return nil
	end
	local Number = nil
	for _, TryOnItem in TryOnItems do
		if not TryOnItem.isUnequipped and TryOnItem.itemType == "Asset" and TryOnItem.itemSubType == AvatarBackground then
			Number = tonumber(TryOnItem.itemId)
			
			if Number then
				return Number
			end
		end
	end
	return nil
end

local function firstEquippedBackgroundId(p1): number?
	-- upvalues: AvatarBackground (copy)
	if not p1 then
		return nil
	end
	local v1 = p1[AvatarBackground]
	
	if not v1 then
		return nil
	end
	local Number = nil
	for i in v1 do
		Number = tonumber(i)
		
		if Number then
			return Number
		end
	end
	return nil
end

return function(p2, p3)
	-- upvalues: AvatarBackground (copy), FFlagAXOutfitSaveSkipUnownedTryOnBackground (copy), AvatarExperienceFlagsModule (copy), FFlagAXTryOnBackgroundRespectsSelection (copy), SelectTryOnBackgroundIdModule (copy), scanTryOnForBackground (copy), NoBackgroundAssetId (copy)
	if not AvatarBackground then
		return nil
	end
	local AvatarExperience = p2 and p2.AvatarExperience or p2
	local IsIgnoreTryOn: boolean = FFlagAXOutfitSaveSkipUnownedTryOnBackground and (p3 ~= nil and p3.ignoreTryOn == true)
	
	if AvatarExperienceFlagsModule.FFlagAXBackgroundsCustomizeHydration and not IsIgnoreTryOn then
		local SelectTryOnBackgroundIdModuleResult = nil
		if FFlagAXTryOnBackgroundRespectsSelection then
			SelectTryOnBackgroundIdModuleResult = SelectTryOnBackgroundIdModule(AvatarExperience)
		else
			local OutfitTryOn = AvatarExperience and (AvatarExperience.AvatarScene and AvatarExperience.AvatarScene.OutfitTryOn)
			SelectTryOnBackgroundIdModuleResult = scanTryOnForBackground(OutfitTryOn and OutfitTryOn.TryOnItems)
		end
		if SelectTryOnBackgroundIdModuleResult then
			return SelectTryOnBackgroundIdModuleResult
		end
	end
	local ProfileConfiguration = AvatarExperience and (AvatarExperience.AvatarScene and AvatarExperience.AvatarScene.ProfileConfiguration)
	
	if ProfileConfiguration and ProfileConfiguration.BackgroundAssetId ~= nil then
		local BackgroundAssetId = ProfileConfiguration.BackgroundAssetId
		
		return if BackgroundAssetId == NoBackgroundAssetId then nil else BackgroundAssetId
	end
	local Character = AvatarExperience and (AvatarExperience.AvatarEditor and AvatarExperience.AvatarEditor.Character)
	local EquippedAssets = Character and Character.EquippedAssets
	
	if not EquippedAssets then
		return nil
	end
	local EquippedAsset = EquippedAssets[AvatarBackground]
	
	if not EquippedAsset then
		return nil
	end
	local Number = nil
	for i in EquippedAsset do
		Number = tonumber(i)
		
		if Number then
			return Number
		end
	end
	return nil
end