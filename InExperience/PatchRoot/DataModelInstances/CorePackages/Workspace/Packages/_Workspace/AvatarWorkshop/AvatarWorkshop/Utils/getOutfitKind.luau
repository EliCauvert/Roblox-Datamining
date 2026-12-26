-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local AvatarExperienceModelModule = require(Parent.AvatarExperienceModel)
local _ = require(Parent.DataHydration.AvatarInventory)
local AvatarAssetTypeMappingsModule = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)
local InventoryOutfitType = AvatarExperienceModelModule.Enums.InventoryOutfitType
local InventoryTypeIdToInventoryOutfitType = AvatarExperienceModelModule.Constants.InventoryTypeIdToInventoryOutfitType
local AssetTypeToAccessoryType = AvatarAssetTypeMappingsModule.assetTypeToAccessoryType
local AssetTypeFromId = AvatarAssetTypeMappingsModule.assetTypeFromId
local List = {
	Enum.AvatarAssetType.Torso,
	Enum.AvatarAssetType.LeftArm,
	Enum.AvatarAssetType.RightArm,
	Enum.AvatarAssetType.LeftLeg,
	Enum.AvatarAssetType.RightLeg
}

local function isFullyQualifiedOutfit(p1): boolean
	-- upvalues: AssetTypeFromId (copy), List (copy), AssetTypeToAccessoryType (copy)
	local AvatarAssetTypes = {}
	
	for _, Asset in p1.assets do
		local AssetTypeFromIdEntry = AssetTypeFromId[Asset.assetType.id]
		
		if AssetTypeFromIdEntry then
			AvatarAssetTypes[AssetTypeFromIdEntry] = true
		end
	end
	for _, Value in List do
		if not AvatarAssetTypes[Value] then
			return false
		end
	end
	for AvatarAssetType in AvatarAssetTypes do
		local AssetTypeToAccessoryTypeEntry = AssetTypeToAccessoryType[AvatarAssetType]
		
		if AssetTypeToAccessoryTypeEntry and AssetTypeToAccessoryTypeEntry ~= Enum.AccessoryType.Hair or AvatarAssetType == Enum.AvatarAssetType.Gear then
			return true
		end
	end
	return false
end

return function(p2, p3): string
	-- upvalues: InventoryTypeIdToInventoryOutfitType (copy), InventoryOutfitType (copy), isFullyQualifiedOutfit (copy)
	local InventoryTypeIdToInventoryOutfitTypeEntry = InventoryTypeIdToInventoryOutfitType[tostring(p2)]
	
	return if InventoryTypeIdToInventoryOutfitTypeEntry == InventoryOutfitType.Avatar then "EditableAvatar" elseif isFullyQualifiedOutfit(p3) then "FullyQualifiedOutfit" elseif InventoryTypeIdToInventoryOutfitTypeEntry == InventoryOutfitType.DynamicHead then "DynamicHead" elseif InventoryTypeIdToInventoryOutfitTypeEntry == InventoryOutfitType.Shoes then "Shoes" elseif InventoryTypeIdToInventoryOutfitTypeEntry == InventoryOutfitType.Animations then "Animations" elseif InventoryTypeIdToInventoryOutfitTypeEntry == InventoryOutfitType.PurchasedMakeup or InventoryTypeIdToInventoryOutfitTypeEntry == InventoryOutfitType.CreatedMakeup then "Makeup" else "Other"
end