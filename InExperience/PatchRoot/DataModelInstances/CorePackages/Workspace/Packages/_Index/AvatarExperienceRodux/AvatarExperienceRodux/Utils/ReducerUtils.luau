-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceRodux").Parent
local Constants = require(Parent.AvatarExperienceCommon).Constants
local FFlagAXCatalogMakeupSupport = require(Parent.AvatarExperienceFlags).FFlagAXCatalogMakeupSupport
local AssetTypeToAssetCategory = require(script.Parent.Parent.Constants).AssetTypeToAssetCategory
local _ = require(script.Parent.Parent.Types.BodyColors)
local _ = require(script.Parent.Parent.Types.OutfitTryOn)
local LookType = Constants.LOOK_TYPE

return {
	filterTryOns = function(List, p1)
		-- upvalues: AssetTypeToAssetCategory (copy)
		local T = {}
		local v1 = nil
		
		for i, Value in List do
			local AssetTypeToAssetCategoryEntry = AssetTypeToAssetCategory[p1.itemSubType]
			local NoAssetTypeToAssetCategoryEntry: boolean = not AssetTypeToAssetCategoryEntry or AssetTypeToAssetCategory[Value.itemSubType] ~= AssetTypeToAssetCategoryEntry
			
			if Value.itemSubType == p1.itemSubType or not NoAssetTypeToAssetCategoryEntry then
				v1 = Value
			else
				T[i] = Value
			end
		end
		return T, v1
	end,
	convertDefaultBodyColorRanges = function(List)
		local List1 = {}
		
		for _, Range in List do
			table.insert(List1, { rangeId = Range[1]:ToHex(), range = Range })
		end
		return List1
	end,
	generateTryOnItemIdKey = function(p2, Text, Avatar)
		-- upvalues: LookType (copy), FFlagAXCatalogMakeupSupport (copy)
		return if Avatar == nil or Avatar ~= LookType.Avatar and (not FFlagAXCatalogMakeupSupport or Avatar ~= LookType.Makeup) then p2 else tostring(p2) .. "-" .. Text
	end,
	generateRecommendedItemsKey = function(p2, p3): string
		return (p3 or "") .. "-" .. (p2 or "")
	end
}