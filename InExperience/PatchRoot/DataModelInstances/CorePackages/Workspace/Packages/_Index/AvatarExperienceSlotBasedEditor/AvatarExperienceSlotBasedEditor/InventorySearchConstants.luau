-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local AvatarExperienceSlotBasedEditor = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor")
local Parent = AvatarExperienceSlotBasedEditor.Parent
local AXCommonModule = require(Parent.AXCommon)
local AvatarExperienceModelModule = require(Parent.AvatarExperienceModel)
local AssetTypeIdStringToName = AXCommonModule.Constants.ASSET_TYPE_ID_STRING_TO_NAME
local AssetTypeNameToIdString = AXCommonModule.Constants.ASSET_TYPE_NAME_TO_ID_STRING
local InventoryOutfitTypeToInventoryTypeId = AvatarExperienceModelModule.Constants.InventoryOutfitTypeToInventoryTypeId
local InventoryOutfitType = AvatarExperienceModelModule.Enums.InventoryOutfitType
local InventorySearchItemTypeModule = require(AvatarExperienceSlotBasedEditor.Enums.InventorySearchItemType)
local _ = require(AvatarExperienceSlotBasedEditor.Types)
local Set = {
	[AssetTypeNameToIdString.Head] = true,
	[AssetTypeNameToIdString.Face] = true
}
local AssetSubtypes = {}

for i, Value in AssetTypeIdStringToName do
	if not Set[i] then
		AssetSubtypes[tonumber(i)] = Value
	end
end
local OutfitSubtypes = {}

for i, Value in InventoryOutfitTypeToInventoryTypeId do
	OutfitSubtypes[Value] = i
end
local Set1 = {
	[InventoryOutfitType.Body] = true,
	[InventoryOutfitType.DynamicHead] = true,
	[InventoryOutfitType.Shoes] = true,
	[InventoryOutfitType.Animations] = true
}
local T = {}

for _, Value1 in {
	Enum.AvatarAssetType.DynamicHead, Enum.AvatarAssetType.MoodAnimation,
	Enum.AvatarAssetType.EyebrowAccessory, Enum.AvatarAssetType.EyelashAccessory,
	Enum.AvatarAssetType.Torso, Enum.AvatarAssetType.LeftArm,
	Enum.AvatarAssetType.RightArm, Enum.AvatarAssetType.LeftLeg,
	Enum.AvatarAssetType.RightLeg, Enum.AvatarAssetType.ClimbAnimation,
	Enum.AvatarAssetType.FallAnimation, Enum.AvatarAssetType.IdleAnimation,
	Enum.AvatarAssetType.JumpAnimation, Enum.AvatarAssetType.RunAnimation,
	Enum.AvatarAssetType.SwimAnimation, Enum.AvatarAssetType.WalkAnimation,
	Enum.AvatarAssetType.LeftShoeAccessory,
	Enum.AvatarAssetType.RightShoeAccessory, Enum.AvatarAssetType.EmoteAnimation
} do
	T[Value1.Value] = true
end
local List = {}

for AssetSubtype in AssetSubtypes do
	if not T[AssetSubtype] then
		table.insert(List, AssetSubtype)
	end
end
table.sort(List)
local List1 = {}

for i1, Value2 in InventoryOutfitTypeToInventoryTypeId do
	if Set1[i1] then
		table.insert(List1, Value2)
	end
end
table.sort(List1)
local AllTabItemCategories = {}

for _, ItemSubType in List do
	table.insert(AllTabItemCategories, {
		itemType = InventorySearchItemTypeModule.Asset,
		itemSubType = ItemSubType
	})
end
for _, ItemSubType1 in List1 do
	table.insert(AllTabItemCategories, {
		itemType = InventorySearchItemTypeModule.Outfit,
		itemSubType = ItemSubType1
	})
end
return {
	KeyPrefix = "InventorySearch:",
	MaxPageLimit = 500,
	AssetSubtypes = AssetSubtypes,
	OutfitSubtypes = OutfitSubtypes,
	SearchableSubtypesByItemType = {
		[InventorySearchItemTypeModule.Asset] = AssetSubtypes,
		[InventorySearchItemTypeModule.Outfit] = OutfitSubtypes
	},
	AllTabItemCategories = AllTabItemCategories
}