-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local MarketplaceUnifiedAction = require(script.Parent.UnifiedEventLogEnums).MarketplaceUnifiedAction
local UnifiedLoggingSurface = require(Parent.AvatarExperienceNavigation).Enums.UnifiedLoggingSurface
local _ = require(Parent.UnifiedEventEnums)
local FFlagUserLibrary = require(Parent.SharedFlags).FFlagUserLibrary
local List = {
	"widgetId", "widgetType", "assetIds", "bundleIds", "widgetItemIds",
	"organicResultIds", "widgetItemPrice", "uiTreatmentType", "themeId",
	"widgetItemWearAfterPurchase", "widgetItemSaveToMyAvatars"
}
local List1 = {
	"assetType", "bundleType", "organicItemPrice", "organicItemWearAfterPurchase",
	"organicItemSaveToMyAvatars", "organicAssetIds", "organicBundleIds"
}

local function isDiscoverySurface(Surface): boolean --[[ Line: 33 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: UnifiedLoggingSurface (copy), FFlagUserLibrary (copy)
	return Surface == UnifiedLoggingSurface.DISCOVERY_HOMEPAGE or (Surface == UnifiedLoggingSurface.DISCOVERY_SEARCH_RESULTS or FFlagUserLibrary and Surface == UnifiedLoggingSurface.USER_LIBRARY)
end

local function isNonEmpty(RequestId): boolean --[[ Line: 39 | Recovered 4 calls inlined by the compiler ]]
	return RequestId ~= nil and RequestId ~= ""
end

return function(Tbl)
	-- upvalues: MarketplaceUnifiedAction (copy), UnifiedLoggingSurface (copy), FFlagUserLibrary (copy), List1 (copy), List (copy), isDiscoverySurface (copy), isNonEmpty (copy)
	local Action = Tbl.action
	
	if Action == MarketplaceUnifiedAction.PURCHASE_SUCCESS or Action == MarketplaceUnifiedAction.PURCHASE_ATTEMPT then
		local Surface = Tbl.surface
		
		if isDiscoverySurface(Surface) then
			local WidgetId = Tbl.widgetId
			local IsNonEmpty: boolean = isNonEmpty(WidgetId)
			
			if IsNonEmpty then
				local WidgetType = Tbl.widgetType
				IsNonEmpty = isNonEmpty(WidgetType)
				
				if IsNonEmpty then
					local WidgetItemIds = Tbl.widgetItemIds
					IsNonEmpty = isNonEmpty(WidgetItemIds)
					
					if IsNonEmpty then
						local RequestId = Tbl.requestId
						IsNonEmpty = isNonEmpty(RequestId)
					end
				end
			end
			local Copy = table.clone(Tbl)
			
			if IsNonEmpty then
				for _, Value in List1 do
					Copy[Value] = nil
				end
				return Copy
			else
				Copy.organicItemPrice = Copy.organicItemPrice or Copy.widgetItemPrice
				Copy.organicAssetIds = Copy.organicAssetIds or Copy.assetIds
				Copy.organicBundleIds = Copy.organicBundleIds or Copy.bundleIds
				
				if Copy.organicItemWearAfterPurchase == nil then
					Copy.organicItemWearAfterPurchase = Copy.widgetItemWearAfterPurchase
				end
				if Copy.organicItemSaveToMyAvatars == nil then
					Copy.organicItemSaveToMyAvatars = Copy.widgetItemSaveToMyAvatars
				end
				for _, Value1 in List do
					Copy[Value1] = nil
				end
				return Copy
			end
		end
	end
	return Tbl
end