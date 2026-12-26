-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.1ms ]]

local AvatarExperienceAnalytics = script:FindFirstAncestor("AvatarExperienceAnalytics")
local Parent = AvatarExperienceAnalytics.Parent
local AXUnifiedEventFilterModule = require(AvatarExperienceAnalytics.AXUnifiedEventFilter)
local UnifiedEventLogEnumsModule = require(AvatarExperienceAnalytics.UnifiedEventLogEnums)
local _ = require(AvatarExperienceAnalytics.Generated.UnifiedEventTypes)
local SendUnifiedEventLogModule = require(AvatarExperienceAnalytics.sendUnifiedEventLog)
local SendFunction = require(AvatarExperienceAnalytics.sendPassthroughUnifiedEventLog).send
local UnifiedEventLoggingUtilsModule = require(AvatarExperienceAnalytics.Utils.UnifiedEventLoggingUtils)
local AvatarExperienceFlagsModule = require(Parent.AvatarExperienceFlags)
local FFlagAXUnifiedEventCounters = AvatarExperienceFlagsModule.FFlagAXUnifiedEventCounters
local FFlagAXUnifiedEventStrictPayloads = AvatarExperienceFlagsModule.FFlagAXUnifiedEventStrictPayloads
local UnifiedLoggingSurface = require(Parent.AvatarExperienceNavigation).Enums.UnifiedLoggingSurface
local DiscoveryTabCategory = require(Parent.AvatarExperienceNavigation).Enums.DiscoveryTabCategory
local AppPage = require(Parent.RobloxAppEnums).AppPage
local FFlagAppIaHomeCampaignSubTab = require(Parent.SharedFlags).FFlagAppIaHomeCampaignSubTab
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SduiErrors = SduiCoreSystemModule.SduiErrors
local SduiLogger = SduiCoreSystemModule.SduiLogger
local FindAnalyticsFieldInAncestorsFunction = SduiCoreSystemModule.findAnalyticsFieldInAncestors
local FindCollectionItemInstancesModule = require(script.Parent.findCollectionItemInstances)
local T = {}
local MarketplaceUnifiedAction = UnifiedEventLogEnumsModule.MarketplaceUnifiedAction
local MarketplaceUnifiedItemType = UnifiedEventLogEnumsModule.MarketplaceUnifiedItemType

local function gridPosition(A: number, B: number)
	if not B or B <= 0 then
		return 1, A
	else
		return math.ceil(A / B), (A - 1) % B + 1
	end
end

return function(p1, List, p2, AnalyticsData, p3, p4): number
	-- upvalues: T (copy), SduiLogger (copy), SduiErrors (copy), FindAnalyticsFieldInAncestorsFunction (copy), UnifiedLoggingSurface (copy), MarketplaceUnifiedItemType (copy), FFlagAppIaHomeCampaignSubTab (copy), AppPage (copy), DiscoveryTabCategory (copy), FindCollectionItemInstancesModule (copy), FFlagAXUnifiedEventStrictPayloads (copy), UnifiedEventLoggingUtilsModule (copy), MarketplaceUnifiedAction (copy), FFlagAXUnifiedEventCounters (copy), AXUnifiedEventFilterModule (copy), SendFunction (copy), SendUnifiedEventLogModule (copy)
	if #List == 0 or #(p2 or T) == 0 then
		SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToLogMarketplaceItemImpressions, {
			name = "SduiMarketplaceItemImpressionsHandler",
			message = `No entries to log: impressionIndexes={#List}, itemAnalyticsDatas={#(p2 or T)}`
		}, p1.appPage)
		
		return 0
	end
	local Data = { analyticsData = AnalyticsData }
	local Surface = FindAnalyticsFieldInAncestorsFunction("surface", Data)
	local ItemType = FindAnalyticsFieldInAncestorsFunction("itemType", Data)
	local UniverseId = FindAnalyticsFieldInAncestorsFunction("universeId", Data)
	local ItemsPerRow = FindAnalyticsFieldInAncestorsFunction("itemsPerRow", Data)
	local Number = if UniverseId == nil then nil else tonumber(UniverseId)
	local Number1 = if ItemsPerRow == nil then nil else tonumber(ItemsPerRow)
	local UnifiedLoggingSurfaceEntry = if Surface == nil then nil else UnifiedLoggingSurface[Surface]
	local MarketplaceUnifiedItemTypeEntry = if ItemType == nil then nil else MarketplaceUnifiedItemType[ItemType]
	
	if not UnifiedLoggingSurfaceEntry then
		SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToLogMarketplaceItemImpressions, {
			name = "SduiMarketplaceItemImpressionsHandler",
			message = `Missing or unknown surface on analytics data: {tostring(Surface)}`
		}, p1.appPage)
		
		return 0
	end
	if not MarketplaceUnifiedItemTypeEntry then
		SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToLogMarketplaceItemImpressions, {
			name = "SduiMarketplaceItemImpressionsHandler",
			message = `Missing or unknown itemType on analytics data: {tostring(ItemType)}`
		}, p1.appPage)
		
		return 0
	end
	local Campaign = if FFlagAppIaHomeCampaignSubTab and p1.appPage == AppPage.Campaign then DiscoveryTabCategory.CAMPAIGN else nil
	local CollectionItemInstancesModule = FindCollectionItemInstancesModule(p4)
	local Count = 0
	
	for _, Value in List do
		local v1 = p2[Value]
		
		if v1 ~= nil then
			local NewValue = (p3 or 0) + Value
			local GridPositionRow = nil
			local GridPositionColumn = nil
			
			if not Number1 or Number1 <= 0 then
				GridPositionRow = 1
				GridPositionColumn = NewValue
			else
				GridPositionRow = math.ceil(NewValue / Number1)
				GridPositionColumn = (NewValue - 1) % Number1 + 1
			end
			if FFlagAXUnifiedEventStrictPayloads then
				local CollectionItemInstancesModuleEntry = CollectionItemInstancesModule[Value]
				local ScreenSize = if CollectionItemInstancesModuleEntry then UnifiedEventLoggingUtilsModule.getScreenSize(CollectionItemInstancesModuleEntry) else nil
				local ElementSizeAndPosition = if CollectionItemInstancesModuleEntry then UnifiedEventLoggingUtilsModule.getElementSizeAndPosition(CollectionItemInstancesModuleEntry) else nil
				local Data1 = {
					action = MarketplaceUnifiedAction.ITEM_IMPRESSION,
					surface = UnifiedLoggingSurfaceEntry,
					category = if FFlagAppIaHomeCampaignSubTab then Campaign else nil,
					itemType = MarketplaceUnifiedItemTypeEntry,
					itemId = v1.id,
					universeId = Number,
					gridPositionRow = GridPositionRow,
					gridPositionColumn = GridPositionColumn,
					screenSizeWidth = if ScreenSize then ScreenSize.screenSizeWidth else nil,
					screenSizeHeight = if ScreenSize then ScreenSize.screenSizeHeight else nil,
					elementSizeWidth = if ElementSizeAndPosition then ElementSizeAndPosition.elementSizeWidth else nil,
					elementSizeHeight = if ElementSizeAndPosition then ElementSizeAndPosition.elementSizeHeight else nil,
					elementCoordinatesX = if ElementSizeAndPosition then ElementSizeAndPosition.elementCoordinatesX else nil,
					elementCoordinatesY = if ElementSizeAndPosition then ElementSizeAndPosition.elementCoordinatesY else nil,
					elementRelativePositionX = if ElementSizeAndPosition then ElementSizeAndPosition.elementRelativePositionX else nil,
					elementRelativePositionY = if ElementSizeAndPosition then ElementSizeAndPosition.elementRelativePositionY else nil
				}
				local FilterResult = nil
				
				if FFlagAXUnifiedEventCounters then
					FilterResult = AXUnifiedEventFilterModule.filter(Data1)
				else
					AXUnifiedEventFilterModule.filter(Data1)
				end
				SendFunction(Data1, nil, if FFlagAXUnifiedEventCounters then { filterPassed = FilterResult } else nil)
				Count += 1
			else
				local Data1 = {
					action = MarketplaceUnifiedAction.ITEM_IMPRESSION,
					surface = UnifiedLoggingSurfaceEntry,
					category = if FFlagAppIaHomeCampaignSubTab then Campaign else nil,
					itemType = MarketplaceUnifiedItemTypeEntry,
					itemId = v1.id,
					universeId = Number,
					gridPositionRow = GridPositionRow,
					gridPositionColumn = GridPositionColumn
				}
				local CollectionItemInstancesModuleEntry = CollectionItemInstancesModule[Value]
				
				if CollectionItemInstancesModuleEntry then
					for i, Value1 in UnifiedEventLoggingUtilsModule.getScreenSize(CollectionItemInstancesModuleEntry) do
						Data1[i] = Value1
					end
					for i1, Value1 in UnifiedEventLoggingUtilsModule.getElementSizeAndPosition(CollectionItemInstancesModuleEntry) do
						Data1[i1] = Value1
					end
				end
				local FilterResult = nil
				
				if FFlagAXUnifiedEventCounters then
					FilterResult = AXUnifiedEventFilterModule.filter(Data1)
				else
					AXUnifiedEventFilterModule.filter(Data1)
				end
				SendUnifiedEventLogModule(Data1, nil, if FFlagAXUnifiedEventCounters then { filterPassed = FilterResult } else nil)
				Count += 1
			end
		end
	end
	if Count == 0 then
		SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToLogMarketplaceItemImpressions, {
			name = "SduiMarketplaceItemImpressionsHandler",
			message = "No valid items found for impression indexes"
		}, p1.appPage)
	end
	return Count
end