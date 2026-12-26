-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local AvatarExperienceSave = script:FindFirstAncestor("AvatarExperienceSave")
local Parent = AvatarExperienceSave.Parent
local FFlagSplitPaneAvatarInitialSnapshot = require(Parent.SharedFlags).FFlagSplitPaneAvatarInitialSnapshot
local AvatarExperienceCommonModule = require(Parent.AvatarExperienceCommon)
local GetSubstateToTrackForChangesModule = require(script.Parent.getSubstateToTrackForChanges)
local AssetOrderRelativelyEqualModule = require(script.Parent.assetOrderRelativelyEqual)
local TutilsModule = require(Parent.tutils)
local _ = require(AvatarExperienceSave.Context.AvatarSaveContext)
local Constants = AvatarExperienceCommonModule.Constants

return function(p1, p2)
	-- upvalues: FFlagSplitPaneAvatarInitialSnapshot (copy), TutilsModule (copy), GetSubstateToTrackForChangesModule (copy), AssetOrderRelativelyEqualModule (copy), Constants (copy)
	return FFlagSplitPaneAvatarInitialSnapshot and p1.lastEquippedOutfitId == nil and p2.lastEquippedOutfitId ~= nil or not TutilsModule.deepEqual(GetSubstateToTrackForChangesModule(p1, false), GetSubstateToTrackForChangesModule(p2, false)) and (TutilsModule.deepEqual(GetSubstateToTrackForChangesModule(p1, true), GetSubstateToTrackForChangesModule(p2, true)) and (AssetOrderRelativelyEqualModule(p1, p2, Constants.LAYERED_ASSET_TYPES) and AssetOrderRelativelyEqualModule(p1, p2, Constants.ASSET_TYPE_ID_STRING_TO_MAKEUP_TYPE)))
end