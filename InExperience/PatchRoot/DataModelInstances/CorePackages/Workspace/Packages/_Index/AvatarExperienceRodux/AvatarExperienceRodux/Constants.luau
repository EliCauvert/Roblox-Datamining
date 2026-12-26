-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AssetTypeNameToIdString = require(script:FindFirstAncestor("AvatarExperienceRodux").Parent.AvatarExperienceCommon).Constants.ASSET_TYPE_NAME_TO_ID_STRING
local AssetCategory = { LCTops = "LCTops", LCBottoms = "LCBottoms" }
local Map = {
	[AssetCategory.LCTops] = {
		AssetTypeNameToIdString.ShirtAccessory,
		AssetTypeNameToIdString.TShirtAccessory,
		AssetTypeNameToIdString.SweaterAccessory
	},
	[AssetCategory.LCBottoms] = {
		AssetTypeNameToIdString.PantsAccessory,
		AssetTypeNameToIdString.ShortsAccessory,
		AssetTypeNameToIdString.DressSkirtAccessory
	}
}
local AssetTypeToAssetCategory = {}

for i, Value in Map do
	for _, Value1 in Value do
		AssetTypeToAssetCategory[Value1] = i
	end
end
return {
	AssetCategory = AssetCategory,
	AssetCategoryToAssetTypes = Map,
	AssetTypeToAssetCategory = AssetTypeToAssetCategory
}