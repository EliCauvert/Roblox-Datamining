-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local AssetTypeNameToIdString = require(AvatarExperienceCommon.Constants).ASSET_TYPE_NAME_TO_ID_STRING
local IsMakeupAssetTypeModule = require(AvatarExperienceCommon.Utils.isMakeupAssetType)
local _ = require(AvatarExperienceCommon.Types.CategoryTypes.CategoryTypes)
local OutfitTypesModule = require(AvatarExperienceCommon.Enums.OutfitTypes)

return function(EyebrowAccessory, Avatar)
	-- upvalues: OutfitTypesModule (copy), IsMakeupAssetTypeModule (copy), AssetTypeNameToIdString (copy)
	return not Avatar or (if Avatar == OutfitTypesModule.Makeup then IsMakeupAssetTypeModule(EyebrowAccessory) or (EyebrowAccessory == AssetTypeNameToIdString.EyebrowAccessory or EyebrowAccessory == AssetTypeNameToIdString.EyelashAccessory) else Avatar == OutfitTypesModule.Avatar or Avatar == OutfitTypesModule.EditableAvatar or true)
end