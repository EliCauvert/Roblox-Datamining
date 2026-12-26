-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local ItemTypeEnum = require(AvatarExperienceCommon.Parent.AvatarExperienceModel).Enums.ItemTypeEnum
local _ = require(AvatarExperienceCommon.Types.TryOnItemComparisonData)
local Map = {
	[tostring(Enum.AssetType.ShirtAccessory.Value)] = "LCTops",
	[tostring(Enum.AssetType.TShirtAccessory.Value)] = "LCTops",
	[tostring(Enum.AssetType.SweaterAccessory.Value)] = "LCTops",
	[tostring(Enum.AssetType.PantsAccessory.Value)] = "LCBottoms",
	[tostring(Enum.AssetType.ShortsAccessory.Value)] = "LCBottoms",
	[tostring(Enum.AssetType.DressSkirtAccessory.Value)] = "LCBottoms"
}

function getTryOnItemComparisonData(p1)
	-- upvalues: Map (copy), ItemTypeEnum (copy)
	local AssetTypes = {}
	local LayeredClothingCategories = {}
	local IsClassicHeadOrFace = false
	local IsDynamicHead = false
	
	local function addAssetTypeAndLayeredClothingCategory(ItemSubType) --[[ Line: 27 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: AssetTypes (copy), Map (upval), LayeredClothingCategories (copy)
		AssetTypes[ItemSubType] = true
		local Entry = Map[ItemSubType]
		
		if Entry then
			LayeredClothingCategories[Entry] = true
		end
	end
	
	if p1.itemType == ItemTypeEnum.Asset then
		local ItemSubType = p1.itemSubType
		addAssetTypeAndLayeredClothingCategory(ItemSubType)
		if p1.itemSubType == tostring(Enum.AssetType.Head.Value) or p1.itemSubType == tostring(Enum.AssetType.Face.Value) then
			IsClassicHeadOrFace = true
		end
	elseif p1.itemType == ItemTypeEnum.Bundle and p1.bundleInfo then
		if p1.itemSubType == tostring(Enum.BundleType.DynamicHead.Value) then
			IsDynamicHead = true
		end
		for _, Value in p1.bundleInfo do
			local AssetType = Value.assetType
			AssetTypes[AssetType] = true
			local Entry = Map[AssetType]
			
			if Entry then
				LayeredClothingCategories[Entry] = true
			end
		end
	end
	return {
		assetTypes = AssetTypes,
		layeredClothingCategories = LayeredClothingCategories,
		isClassicHeadOrFace = IsClassicHeadOrFace,
		isDynamicHead = IsDynamicHead,
		itemType = p1.itemType,
		itemSubType = p1.itemSubType
	}
end

return getTryOnItemComparisonData