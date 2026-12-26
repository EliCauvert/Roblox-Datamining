-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.9ms ]]

local AvatarExperienceAnalytics = script:FindFirstAncestor("AvatarExperienceAnalytics")
local Parent = AvatarExperienceAnalytics.Parent
local _ = require(Parent.AvatarExperienceCommon)
local CryoModule = require(Parent.Cryo)
local _ = require(Parent.UnifiedEventEnums)
local CartIdServiceModule = require(AvatarExperienceAnalytics.Lib.CartIdService)
local UnifiedEventLogEnumsModule = require(AvatarExperienceAnalytics.UnifiedEventLogEnums)
local GetMarketplaceUnifiedAssetTypeModule = require(AvatarExperienceAnalytics.Utils.getMarketplaceUnifiedAssetType)
local GetMarketplaceUnifiedBundleTypeModule = require(AvatarExperienceAnalytics.Utils.getMarketplaceUnifiedBundleType)
local GetWidgetAttributionFieldsModule = require(AvatarExperienceAnalytics.Utils.getWidgetAttributionFields)
local FFlagAXUnifiedEventStrictPayloads = require(Parent.AvatarExperienceFlags).FFlagAXUnifiedEventStrictPayloads
local _ = require(AvatarExperienceAnalytics.Generated.UnifiedEventTypes)

local function appendMISPrefixToCartId(Text): string
	return "MIS_" .. Text
end

return function(List, List1, p1, p2, Action, p3, p4, p5)
	-- upvalues: CartIdServiceModule (copy), UnifiedEventLogEnumsModule (copy), FFlagAXUnifiedEventStrictPayloads (copy), GetMarketplaceUnifiedAssetTypeModule (copy), GetMarketplaceUnifiedBundleTypeModule (copy), GetWidgetAttributionFieldsModule (copy), CryoModule (copy)
	local NewPriceInRobux = 0
	local List2 = {}
	local List3 = {}
	local NewPriceInRobux1 = 0
	local List4 = {}
	local List5 = {}
	local List6 = {}
	local JoinResults = {}
	local v1 = nil
	
	for _, Value in List do
		if p1 and (p1.lookAssetInfos[Value.itemId] or p1.lookBundleInfos[Value.itemId]) then
			if p1.lookAssetInfos[Value.itemId] then
				table.insert(List2, Value.itemId)
				NewPriceInRobux += Value.priceInRobux
			elseif p1.lookBundleInfos[Value.itemId] then
				table.insert(List3, Value.itemId)
				NewPriceInRobux += Value.priceInRobux
			end
		elseif p2 and (p2.lookAssetInfos[Value.itemId] or p2.lookBundleInfos[Value.itemId]) then
			if p2.lookAssetInfos[Value.itemId] then
				table.insert(List4, Value.itemId)
				NewPriceInRobux1 += Value.priceInRobux
			elseif p2.lookBundleInfos[Value.itemId] then
				table.insert(List5, Value.itemId)
				NewPriceInRobux1 += Value.priceInRobux
			end
		else
			v1 = nil
			
			for _, Value1 in List1 do
				if Value1.itemId == Value.itemId and Value1.itemType == Value.itemType then
					v1 = Value1
					break
				end
			end
			table.insert(List6, {
				cartId = "MIS_" .. CartIdServiceModule.getCartId(),
				action = Action,
				itemId = Value.itemId,
				itemType = if Value.itemType == "Asset" then UnifiedEventLogEnumsModule.MarketplaceUnifiedItemType.ASSET else UnifiedEventLogEnumsModule.MarketplaceUnifiedItemType.BUNDLE,
				surface = if FFlagAXUnifiedEventStrictPayloads then p3 else nil,
				assetType = if Value.itemType == "Asset" then if FFlagAXUnifiedEventStrictPayloads then GetMarketplaceUnifiedAssetTypeModule(Value.itemSubType) else Value.itemSubType else nil,
				bundleType = if Value.itemType == "Bundle" then if FFlagAXUnifiedEventStrictPayloads then GetMarketplaceUnifiedBundleTypeModule(Value.itemSubType) else Value.itemSubType else nil,
				widgetId = if v1.widgetInfo then v1.widgetInfo.widgetId else nil,
				widgetType = if v1.widgetInfo then v1.widgetInfo.widgetType else nil,
				widgetItemPrice = if v1.widgetInfo then Value.priceInRobux else nil,
				organicItemPrice = if v1.widgetInfo then nil else Value.priceInRobux,
				status = Value.status
			})
			local WidgetAttributionFieldsModule = if FFlagAXUnifiedEventStrictPayloads then GetWidgetAttributionFieldsModule(v1.widgetInfo) else nil
			
			if WidgetAttributionFieldsModule then
				JoinResults[#List6] = CryoModule.Dictionary.join(WidgetAttributionFieldsModule, {
					widgetAssetType = if Value.itemType == "Asset" then GetMarketplaceUnifiedAssetTypeModule(Value.itemSubType) else nil,
					widgetBundleType = if Value.itemType == "Bundle" then GetMarketplaceUnifiedBundleTypeModule(Value.itemSubType) else nil
				})
			end
		end
	end
	if #List2 > 0 or #List3 > 0 then
		local Joined: string = if #List2 > 0 then table.concat(List2, ",") else ""
		local Joined1: string = if #List3 > 0 then table.concat(List3, ",") else ""
		local Data = {
			cartId = "MIS_" .. CartIdServiceModule.getCartId(),
			action = Action,
			itemId = p1.itemId,
			itemType = UnifiedEventLogEnumsModule.MarketplaceUnifiedItemType.LOOK,
			surface = if FFlagAXUnifiedEventStrictPayloads then p3 else nil
		}
		
		if p1.isOrganicLook then
			Data.organicAssetIds = Joined
			Data.organicBundleIds = Joined1
			Data.organicItemPrice = NewPriceInRobux
		else
			Data.assetIds = Joined
			Data.bundleIds = Joined1
			Data.widgetItemPrice = NewPriceInRobux
		end
		table.insert(List6, Data)
		local WidgetAttributionFieldsModule = if FFlagAXUnifiedEventStrictPayloads and not p1.isOrganicLook then GetWidgetAttributionFieldsModule(p4) else nil
		
		if WidgetAttributionFieldsModule then
			JoinResults[#List6] = WidgetAttributionFieldsModule
		end
	end
	if #List4 > 0 or #List5 > 0 then
		local Joined: string = if #List4 > 0 then table.concat(List4, ",") else ""
		local Joined2: string = if #List5 > 0 then table.concat(List5, ",") else ""
		local Data = {
			cartId = "MIS_" .. CartIdServiceModule.getCartId(),
			action = Action,
			itemId = p2.itemId,
			itemType = UnifiedEventLogEnumsModule.MarketplaceUnifiedItemType.LOOK,
			surface = if FFlagAXUnifiedEventStrictPayloads then p3 else nil
		}
		
		if p2.isOrganicLook then
			Data.organicAssetIds = Joined
			Data.organicBundleIds = Joined2
			Data.organicItemPrice = NewPriceInRobux1
		else
			Data.assetIds = Joined
			Data.bundleIds = Joined2
			Data.widgetItemPrice = NewPriceInRobux1
		end
		table.insert(List6, Data)
		local WidgetAttributionFieldsModule = if FFlagAXUnifiedEventStrictPayloads and not p2.isOrganicLook then GetWidgetAttributionFieldsModule(p5) else nil
		
		if WidgetAttributionFieldsModule then
			JoinResults[#List6] = WidgetAttributionFieldsModule
		end
	end
	return List6, JoinResults
end