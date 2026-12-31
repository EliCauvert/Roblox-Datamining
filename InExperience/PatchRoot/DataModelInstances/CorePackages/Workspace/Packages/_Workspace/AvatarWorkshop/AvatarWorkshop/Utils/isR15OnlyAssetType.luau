local AvatarAssetTypeMappingsModule = require(script:FindFirstAncestor("AvatarWorkshop").Constants.AvatarAssetTypeMappings)
local LayeredClothingOrder = AvatarAssetTypeMappingsModule.layeredClothingOrder
local AssetTypeToMakeupType = AvatarAssetTypeMappingsModule.assetTypeToMakeupType

return function(AvatarAssetType): boolean
	-- upvalues: LayeredClothingOrder (copy), AssetTypeToMakeupType (copy)
	return AvatarAssetType ~= Enum.AvatarAssetType.HairAccessory and (LayeredClothingOrder[AvatarAssetType] ~= nil or AssetTypeToMakeupType[AvatarAssetType] ~= nil)
end