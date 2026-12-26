-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.1ms ]]

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local AXCommonModule = require(Parent.AXCommon)
local AvatarExperienceModelModule = require(Parent.AvatarExperienceModel)
local CryoModule = require(Parent.Cryo)
local Constants = AXCommonModule.Constants
local ItemTypeEnum = AvatarExperienceModelModule.Enums.ItemTypeEnum
local AssetTypeToAccessoryType = Constants.ASSET_TYPE_TO_ACCESSORY_TYPE
local AssetTypeNameToIdString = Constants.ASSET_TYPE_NAME_TO_ID_STRING
local AssetTypeIdStringToHumanoidDescriptionProp = Constants.ASSET_TYPE_ID_STRING_TO_HUMANOID_DESCRIPTION_PROP
local LayeredClothingOrder = Constants.LAYERED_CLOTHING_ORDER
local LayeredAssetTypes = Constants.LAYERED_ASSET_TYPES
local BodyBundleTypeId = Constants.BODY_BUNDLE_TYPE_ID
local ShoesBundleTypeId = Constants.SHOES_BUNDLE_TYPE_ID
local DynamicHeadBundleTypeId = Constants.DYNAMIC_HEAD_BUNDLE_TYPE_ID
local _ = require(AvatarExperienceInspectAndBuy.Types)

local function _(p1, p2)
	-- upvalues: LayeredClothingOrder (copy), AssetTypeToAccessoryType (copy), LayeredAssetTypes (copy)
	return {
		AssetId = tonumber(p2) or 0,
		Order = LayeredClothingOrder[p1],
		AccessoryType = AssetTypeToAccessoryType[p1],
		IsLayered = LayeredAssetTypes[p1] ~= nil
	}
end

local _ = function(p1, AccessoryTypes)
	-- upvalues: CryoModule (copy)
	return CryoModule.List.filter(p1, function(p2): boolean
		-- upvalues: AccessoryTypes (copy)
		for _, Value in AccessoryTypes do
			if p2.AccessoryType == Value then
				return false
			end
		end
		return true
	end)
end

local function v18(AssetsInBundle, List)
	-- upvalues: AssetTypeToAccessoryType (copy), LayeredClothingOrder (copy), LayeredAssetTypes (copy)
	local List1 = {}
	local Flag = nil
	
	for _, Value in AssetsInBundle do
		local AssetType = Value.assetType
		local Id = Value.id
		
		if AssetType and Id then
			local AssetTypeToAccessoryTypeEntry = AssetTypeToAccessoryType[AssetType]
			Flag = true
			
			if List then
				Flag = false
				
				for _, Value1 in List do
					if AssetTypeToAccessoryTypeEntry == Value1 then
						Flag = true
						break
					end
				end
			end
			if Flag and AssetTypeToAccessoryTypeEntry then
				table.insert(List1, {
					AssetId = tonumber(Id) or 0,
					Order = LayeredClothingOrder[AssetType],
					AccessoryType = AssetTypeToAccessoryType[AssetType],
					IsLayered = LayeredAssetTypes[AssetType] ~= nil
				})
			end
		end
	end
	return List1
end

local function v19(Humanoid: Humanoid, List)
	-- upvalues: CryoModule (copy)
	local Accessories = Humanoid:GetAccessories(true)
	local AccessoryTypes = {}
	
	for _, Value in List do
		table.insert(AccessoryTypes, Value.AccessoryType)
	end
	Humanoid:SetAccessories(CryoModule.List.join(CryoModule.List.filter(Accessories, function(p2): boolean
		-- upvalues: AccessoryTypes (copy)
		for _, Value in AccessoryTypes do
			if p2.AccessoryType == Value then
				return false
			end
		end
		return true
	end), List), true)
end

return function(p2, Humanoid: Humanoid)
	-- upvalues: ItemTypeEnum (copy), AssetTypeToAccessoryType (copy), AssetTypeIdStringToHumanoidDescriptionProp (copy), AssetTypeNameToIdString (copy), LayeredClothingOrder (copy), LayeredAssetTypes (copy), v19 (copy), BodyBundleTypeId (copy), v18 (copy), ShoesBundleTypeId (copy), DynamicHeadBundleTypeId (copy)
	if p2.itemType == ItemTypeEnum.Asset and (AssetTypeToAccessoryType[p2.itemSubType] or AssetTypeIdStringToHumanoidDescriptionProp[p2.itemSubType]) then
		local ItemSubType = p2.itemSubType
		local ItemId = p2.itemId
		local AssetTypeIdStringToHumanoidDescriptionPropEntry = AssetTypeIdStringToHumanoidDescriptionProp[ItemSubType]
		
		if ItemId and ItemSubType ~= AssetTypeNameToIdString.Gear and AssetTypeToAccessoryType[ItemSubType] then
			v19(Humanoid, {
				{
					AssetId = tonumber(ItemId) or 0,
					Order = LayeredClothingOrder[ItemSubType],
					AccessoryType = AssetTypeToAccessoryType[ItemSubType],
					IsLayered = LayeredAssetTypes[ItemSubType] ~= nil
				}
			})
		elseif AssetTypeIdStringToHumanoidDescriptionPropEntry and ItemId then
			Humanoid[AssetTypeIdStringToHumanoidDescriptionPropEntry] = ItemId
		end
	end
	if p2.itemType == ItemTypeEnum.Bundle and p2.assetsInBundle and p2.itemSubType == BodyBundleTypeId then
		local v1 = v18(p2.assetsInBundle, { Enum.AccessoryType.Hair })
		
		if #v1 > 0 then
			v19(Humanoid, v1)
		end
		for _, Value in p2.assetsInBundle do
			local AssetType = Value.assetType
			
			if AssetType then
				local AssetTypeIdStringToHumanoidDescriptionPropEntry = AssetTypeIdStringToHumanoidDescriptionProp[AssetType]
				
				if AssetTypeToAccessoryType[AssetType] ~= Enum.AccessoryType.Hair and AssetTypeIdStringToHumanoidDescriptionPropEntry and Value.id then
					Humanoid[AssetTypeIdStringToHumanoidDescriptionPropEntry] = Value.id
				end
			end
		end
	end
	if p2.itemSubType == ShoesBundleTypeId and p2.assetsInBundle then
		local v2 = v18(p2.assetsInBundle, {
			Enum.AccessoryType.LeftShoe,
			Enum.AccessoryType.RightShoe
		})
		
		if #v2 > 0 then
			v19(Humanoid, v2)
		end
	end
	if p2.itemSubType == DynamicHeadBundleTypeId and p2.assetsInBundle then
		for _, Value in p2.assetsInBundle do
			local AssetType = Value.assetType
			local Id = Value.id
			
			if AssetType then
				local AssetTypeIdStringToHumanoidDescriptionPropEntry = AssetTypeIdStringToHumanoidDescriptionProp[AssetType]
				
				if AssetTypeIdStringToHumanoidDescriptionPropEntry and Id then
					Humanoid[AssetTypeIdStringToHumanoidDescriptionPropEntry] = Id
				end
			end
		end
	end
end