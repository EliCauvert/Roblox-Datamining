-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.7ms ]]

local AvatarExperienceAnalytics = script:FindFirstAncestor("AvatarExperienceAnalytics")
local Parent = AvatarExperienceAnalytics.Parent
local CollectionService = game:GetService("CollectionService")
local CryoModule = require(Parent.Cryo)
local UnifiedEventLogConstantsModule = require(script.Parent.UnifiedEventLogConstants)
local UnifiedEventLogEnumsModule = require(script.Parent.UnifiedEventLogEnums)
local UnifiedEventLoggingUtilsModule = require(AvatarExperienceAnalytics.Utils.UnifiedEventLoggingUtils)
local SendUnifiedEventLogModule = require(script.Parent.sendUnifiedEventLog)
local SendUnifiedEventLogForInstanceModule = require(script.Parent.sendUnifiedEventLogForInstance)
local MapAnalyticsMetadataFieldsModule = require(AvatarExperienceAnalytics.Utils.mapAnalyticsMetadataFields)
local _ = require(script.Parent.Generated.UnifiedEventTypes)
local AvatarExperienceFlagsModule = require(Parent.AvatarExperienceFlags)
local UnifiedSelectionListStoreModule = require(script.Parent.Store.UnifiedSelectionListStore)
local LastDeferredSingleItemStoreModule = require(script.Parent.Store.LastDeferredSingleItemStore)
local FFlagAXMISEnableMultiShoppingUnifiedEvents = AvatarExperienceFlagsModule.FFlagAXMISEnableMultiShoppingUnifiedEvents
local FFlagAXFixSingleItemPurchaseWidgetLogging = AvatarExperienceFlagsModule.FFlagAXFixSingleItemPurchaseWidgetLogging
local FFlagAXFixUnifiedPurchaseFieldLanding = AvatarExperienceFlagsModule.FFlagAXFixUnifiedPurchaseFieldLanding
local FFlagAXFixDeferredItemIdTypeMatch = AvatarExperienceFlagsModule.FFlagAXFixDeferredItemIdTypeMatch
local FFlagAXUnifiedEventStrictPayloads = AvatarExperienceFlagsModule.FFlagAXUnifiedEventStrictPayloads

local function fillUnsetFields(p1, p2)
	-- upvalues: CryoModule (copy)
	return CryoModule.Dictionary.join(p2 or {}, p1)
end

local function getUnsetInstanceFields(Object, List)
	-- upvalues: UnifiedEventLogConstantsModule (copy)
	local T = {}
	
	if List then
		for i, Value in List do
			T[i] = Value
		end
	end
	for i1 in T do
		if Object:GetAttribute(UnifiedEventLogConstantsModule.ATTRIBUTE_PREFIX .. i1) ~= nil then
			T[i1] = nil
		end
	end
	return T
end

return function(p1, p2)
	-- upvalues: FFlagAXFixUnifiedPurchaseFieldLanding (copy), MapAnalyticsMetadataFieldsModule (copy), FFlagAXMISEnableMultiShoppingUnifiedEvents (copy), UnifiedSelectionListStoreModule (copy), UnifiedEventLogConstantsModule (copy), FFlagAXFixDeferredItemIdTypeMatch (copy), FFlagAXFixSingleItemPurchaseWidgetLogging (copy), UnifiedEventLogEnumsModule (copy), LastDeferredSingleItemStoreModule (copy), UnifiedEventLoggingUtilsModule (copy), CryoModule (copy), SendUnifiedEventLogModule (copy), FFlagAXUnifiedEventStrictPayloads (copy), CollectionService (copy), SendUnifiedEventLogForInstanceModule (copy), getUnsetInstanceFields (copy)
	if FFlagAXFixUnifiedPurchaseFieldLanding then
		p1 = MapAnalyticsMetadataFieldsModule(p1)
	end
	if FFlagAXMISEnableMultiShoppingUnifiedEvents then
		local Text = UnifiedEventLogConstantsModule.ATTRIBUTE_PREFIX .. "itemId"
		local Text1 = UnifiedEventLogConstantsModule.ATTRIBUTE_PREFIX .. "itemType"
		local v1 = nil
		
		for _, Value in UnifiedSelectionListStoreModule.getSelectionList() do
			if (if FFlagAXFixDeferredItemIdTypeMatch then tostring(Value[Text]) == tostring(p1.itemId) else Value[Text] == p1.itemId) and tostring(Value[Text1]) == tostring(p1.itemType) then
				v1 = Value
				break
			end
		end
		if not FFlagAXFixSingleItemPurchaseWidgetLogging or v1 ~= nil then
			local JoinResult = CryoModule.Dictionary.join(UnifiedEventLoggingUtilsModule.getFieldsToSendFromInstanceAttributes(v1), p1)
			SendUnifiedEventLogModule(if FFlagAXUnifiedEventStrictPayloads then CryoModule.Dictionary.join(p2 or {}, JoinResult) else JoinResult)
			
			return
		end
		if p1.action == UnifiedEventLogEnumsModule.MarketplaceUnifiedAction.PURCHASE_SUCCESS then
			local Snapshot = LastDeferredSingleItemStoreModule.getSnapshot()
			LastDeferredSingleItemStoreModule.clearSnapshot()
			
			if Snapshot then
				local JoinResult = CryoModule.Dictionary.join(UnifiedEventLoggingUtilsModule.getFieldsToSendFromInstanceAttributes(Snapshot), p1)
				SendUnifiedEventLogModule(if FFlagAXUnifiedEventStrictPayloads then CryoModule.Dictionary.join(p2 or {}, JoinResult) else JoinResult)
				
				return
			end
		end
		SendUnifiedEventLogModule(if FFlagAXUnifiedEventStrictPayloads then CryoModule.Dictionary.join(p2 or {}, p1) else p1)
	else
		local Tagged = CollectionService:GetTagged(UnifiedEventLogConstantsModule.LAST_ACTIVATED_TAG_NAME)
		
		if #Tagged <= 0 then
			SendUnifiedEventLogModule(if FFlagAXUnifiedEventStrictPayloads then CryoModule.Dictionary.join(p2 or {}, p1) else p1)
			
			return
		end
		for _, Value in Tagged do
			SendUnifiedEventLogForInstanceModule(Value, if FFlagAXUnifiedEventStrictPayloads then CryoModule.Dictionary.join(getUnsetInstanceFields(Value, p2), p1) else p1, {
				includeScreenSize = true,
				includeElementSizeAndPosition = true
			})
		end
	end
end