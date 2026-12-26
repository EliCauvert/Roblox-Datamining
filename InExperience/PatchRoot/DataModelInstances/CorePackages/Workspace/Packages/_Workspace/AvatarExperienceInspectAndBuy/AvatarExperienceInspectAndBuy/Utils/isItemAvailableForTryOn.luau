-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local _ = require(AvatarExperienceInspectAndBuy.Types)
local Constants = require(Parent.AXCommon).Constants
local AssetTypeToAccessoryType = Constants.ASSET_TYPE_TO_ACCESSORY_TYPE
local AssetTypeIdStringToHumanoidDescriptionProp = Constants.ASSET_TYPE_ID_STRING_TO_HUMANOID_DESCRIPTION_PROP
local LayeredAssetTypes = Constants.LAYERED_ASSET_TYPES
local AvatarAnimationsBundleTypeId = Constants.AVATAR_ANIMATIONS_BUNDLE_TYPE_ID
local ShoesBundleTypeId = Constants.SHOES_BUNDLE_TYPE_ID
local AvatarBackground = Constants.ASSET_TYPE_NAME_TO_ID_STRING.AvatarBackground
local ItemTypeEnum = require(Parent.AvatarExperienceModel).Enums.ItemTypeEnum
local AvatarExperienceFlagsModule = require(Parent.AvatarExperienceFlags)

return function(Character, p1)
	-- upvalues: ItemTypeEnum (copy), AvatarAnimationsBundleTypeId (copy), ShoesBundleTypeId (copy), AvatarBackground (copy), AvatarExperienceFlagsModule (copy), AssetTypeToAccessoryType (copy), AssetTypeIdStringToHumanoidDescriptionProp (copy), LayeredAssetTypes (copy)
	local ItemSubType = p1.itemSubType
	local IsRigTypeMatch: boolean = Character and (Character.Humanoid and Character.Humanoid.RigType == Enum.HumanoidRigType.R6)
	
	if p1.itemType == ItemTypeEnum.Bundle and ItemSubType == AvatarAnimationsBundleTypeId then
		return false
	elseif p1.itemType == ItemTypeEnum.Bundle and ItemSubType == ShoesBundleTypeId and IsRigTypeMatch then
		return false
	elseif p1.itemType ~= ItemTypeEnum.Asset then
		return true
	elseif not ItemSubType then
		return false
	elseif ItemSubType == AvatarBackground then
		return AvatarExperienceFlagsModule.FFlagAXBackgroundsTryOn
	else
		local HasLayeredAssetType: boolean = IsRigTypeMatch and LayeredAssetTypes[ItemSubType] ~= nil
		
		return (AssetTypeToAccessoryType[ItemSubType] ~= nil or AssetTypeIdStringToHumanoidDescriptionProp[ItemSubType] ~= nil) and not HasLayeredAssetType
	end
end