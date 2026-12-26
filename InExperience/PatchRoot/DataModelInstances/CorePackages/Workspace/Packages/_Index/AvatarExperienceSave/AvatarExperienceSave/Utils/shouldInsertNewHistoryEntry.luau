-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local AvatarExperienceSave = script:FindFirstAncestor("AvatarExperienceSave")
local Parent = AvatarExperienceSave.Parent
local FFlagSplitPaneAvatarInitialSnapshot = require(Parent.SharedFlags).FFlagSplitPaneAvatarInitialSnapshot
local TutilsModule = require(Parent.tutils)
local AvatarExperienceCommonModule = require(Parent.AvatarExperienceCommon)
local AvatarExperienceModelModule = require(Parent.AvatarExperienceModel)
local _ = require(AvatarExperienceSave.Context.AvatarSaveContext)
local ItemTypeEnum = AvatarExperienceModelModule.Enums.ItemTypeEnum
local GetSubstateToTrackForChangesModule = require(AvatarExperienceSave.Utils.getSubstateToTrackForChanges)
local AssetOrderRelativelyEqualModule = require(AvatarExperienceSave.Utils.assetOrderRelativelyEqual)
local Constants = AvatarExperienceCommonModule.Constants
local _ = require(Parent.AvatarExperienceRodux)

return function(p1, p2): boolean
	-- upvalues: FFlagSplitPaneAvatarInitialSnapshot (copy), GetSubstateToTrackForChangesModule (copy), TutilsModule (copy), AssetOrderRelativelyEqualModule (copy), Constants (copy), ItemTypeEnum (copy)
	if FFlagSplitPaneAvatarInitialSnapshot and p1.lastEquippedOutfitId ~= nil and p2.lastEquippedOutfitId ~= nil and p1.lastEquippedOutfitId ~= p2.lastEquippedOutfitId then
		return true
	end
	local SubstateToTrackForChangesModule = GetSubstateToTrackForChangesModule(p1, true)
	local SubstateToTrackForChangesModule1 = GetSubstateToTrackForChangesModule(p2, true)
	
	if TutilsModule.deepEqual(SubstateToTrackForChangesModule, SubstateToTrackForChangesModule1) and AssetOrderRelativelyEqualModule(p1, p2, Constants.LAYERED_ASSET_TYPES) and AssetOrderRelativelyEqualModule(p1, p2, Constants.ASSET_TYPE_ID_STRING_TO_MAKEUP_TYPE) then
		return false
	end
	local Flag = true
	
	for _, Value in SubstateToTrackForChangesModule1.OutfitTryOn.TryOnItems or {} do
		if Value.itemType == ItemTypeEnum.Bundle and TutilsModule.fieldCount(Value.bundleInfo or {}) == 0 then
			Flag = false
			
			return Flag
		end
	end
	return Flag
end