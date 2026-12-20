local DiscoveryAnalytics = script:FindFirstAncestor("DiscoveryAnalytics")
local Parent = DiscoveryAnalytics.Parent
local DeviceIdsModule = require(Parent.Data.DeviceIds)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local DiscoveryAnalyticsExperimentsModule = require(DiscoveryAnalytics.Generated.DiscoveryAnalyticsExperiments)
local EncodeGameImpressionsModule = require(DiscoveryAnalytics.encodeGameImpressions)

local function _()
	-- upvalues: Parent (copy)
	return require(Parent.Localization.createLocalizationStore).getLocalizationStore().getLocaleId(false)
end

local _ = function()
	-- upvalues: HostFlagsModule (copy), DeviceIdsModule (copy)
	return if HostFlagsModule().FFlagLuaAppGameImpressionsMobileAdsId then DeviceIdsModule.mobileAdvertisingId() else nil
end

local function toImpressions(Indexes, p1)
	local List = {}
	
	for _, index in Indexes do
		local Item = p1[index]
		
		if Item ~= nil then
			table.insert(List, { index = index, item = Item })
		end
	end
	return List
end

local function checkSponsoredGamePreviewVideo(List, EventContext)
	-- upvalues: DiscoveryAnalytics (copy), DiscoveryAnalyticsExperimentsModule (copy)
	local DiscoveryEventErrorAnalyticsModule = require(DiscoveryAnalytics.Telemetry.DiscoveryEventErrorAnalytics)
	
	for _, value in List do
		local Item = value.item
		
		if Item.isSponsored and Item.sponsoredGamePreviewVideoEligible then
			if EventContext == "Home" then
				DiscoveryAnalyticsExperimentsModule.SponsoredGamePreviewVideo.logExposure()
				break
			else
				DiscoveryEventErrorAnalyticsModule.reportError("SponsoredGamePreviewVideoEligibleImpressionOutsideHome", "A sponsored GPV-eligible tile was impressed outside Home; exposure was suppressed", { pageContext = EventContext, entryIndex = value.index })
				break
			end
		end
	end
end

local function send(p2, EventContext, p3, p4, p5)
	-- upvalues: DiscoveryAnalytics (copy), EncodeGameImpressionsModule (copy)
	local DiscoveryEventErrorAnalyticsModule = require(DiscoveryAnalytics.Telemetry.DiscoveryEventErrorAnalytics)
	local GameImpressionsEventFunction: (any, any) -> () = require(DiscoveryAnalytics.Events.GameImpressionsAnalytics).gameImpressionsEvent
	local ReportGameImpressionCountsFunction: (any, any, any) -> () = require(DiscoveryAnalytics.Events.GameImpressionCountsAnalytics).reportGameImpressionCounts
	local EncodeGameImpressionsModuleResult = EncodeGameImpressionsModule(p2, p3)
	local SearchFields = p4.searchFields
	
	for _, blankIndice in EncodeGameImpressionsModuleResult.blankIndices do
		DiscoveryEventErrorAnalyticsModule.reportError("InvalidGameImpressionCollectionItemType", "An impression for a blank tile was attempted to be logged, which should not happen.", {
			entryIndex = blankIndice,
			pageContext = p4.pageContext,
			emphasisFlag = if SearchFields then SearchFields.emphasisFlag else nil,
			sortPos = if SearchFields then SearchFields.sortPos else nil,
			gameSortId = p4.gameSortId
		})
	end
	GameImpressionsEventFunction(EventContext, EncodeGameImpressionsModuleResult.eventFields)
	ReportGameImpressionCountsFunction(EventContext, EncodeGameImpressionsModuleResult.impressionsCount, p5)
end

return table.freeze({
	sendFromTopicContents = function(p6, p7, p8)
		-- upvalues: DiscoveryAnalytics (copy), toImpressions (copy), checkSponsoredGamePreviewVideo (copy), send (copy), Parent (copy), HostFlagsModule (copy), DeviceIdsModule (copy)
		local LogFeedItemRowDataHitFunction: () -> () = require(DiscoveryAnalytics.Events.FeedItemRowDataAnalytics).logFeedItemRowDataHit
		local LogFeedItemRowDataMissingFunction: () -> () = require(DiscoveryAnalytics.Events.FeedItemRowDataAnalytics).logFeedItemRowDataMissing
		local LogFailureFunction: (any) -> () = p8.logFailure
		
		if p6 and #p6 ~= 0 then
			local Impressions = toImpressions(p6, p7)
			checkSponsoredGamePreviewVideo(Impressions, p8.eventContext)
			
			if p8.startRow then
				LogFeedItemRowDataHitFunction()
			else
				LogFeedItemRowDataMissingFunction()
			end
			send(Impressions, p8.eventContext, {
				itemsPerRow = p8.itemsPerRow,
				isGridTiles = p8.isGridTiles,
				startRow = p8.startRow,
				sortAnalyticsData = p8.sortAnalyticsData,
				fields = {
					sortPos = p8.sortPos,
					gameSetTypeId = p8.gameSortId,
					gameSetTargetId = p8.gameSetTargetId,
					pageId = p8.pageId,
					componentType = p8.componentType,
					locale = require(Parent.Localization.createLocalizationStore).getLocalizationStore().getLocaleId(false),
					appliedFilters = p8.appliedFilters,
					loadSource = p8.loadSource,
					sortSubId = p8.sortSubId
				},
				mobileAdvertisingId = if HostFlagsModule().FFlagLuaAppGameImpressionsMobileAdsId then DeviceIdsModule.mobileAdvertisingId() else nil
			}, { gameSortId = p8.gameSortId })
			
			return
		elseif LogFailureFunction then
			LogFailureFunction(`Missing impressionsToSend or impressionsToSend == 0 {p6}`)
		end
	end,
	sendFromSearch = function(p6, p7, p8)
		-- upvalues: Parent (copy), send (copy), toImpressions (copy), HostFlagsModule (copy), DeviceIdsModule (copy)
		if not p6 or #p6 == 0 then return end
		local Copy = table.clone(p8.searchFields)
		Copy.locale = require(Parent.Localization.createLocalizationStore).getLocalizationStore().getLocaleId(false)
		
		if p8.componentType ~= nil then
			Copy.componentType = p8.componentType
		end
		send(toImpressions(p6, p7), p8.eventContext, {
			itemsPerRow = p8.itemsPerRow,
			isGridTiles = p8.isGridTiles,
			startRow = p8.startRowNumber,
			fields = Copy,
			mobileAdvertisingId = if HostFlagsModule().FFlagLuaAppGameImpressionsMobileAdsId then DeviceIdsModule.mobileAdvertisingId() else nil
		}, {
			pageContext = p8.eventContext,
			searchFields = p8.searchFields
		})
	end,
	sendFromGameDetails = function(p6, p7, p8)
		-- upvalues: send (copy), toImpressions (copy), Parent (copy), HostFlagsModule (copy), DeviceIdsModule (copy)
		send(toImpressions(p6, p7), "recommended", {
			fields = {
				locale = require(Parent.Localization.createLocalizationStore).getLocalizationStore().getLocaleId(false),
				refId = p8.refId
			},
			mobileAdvertisingId = if HostFlagsModule().FFlagLuaAppGameImpressionsMobileAdsId then DeviceIdsModule.mobileAdvertisingId() else nil
		}, {})
	end,
	sendFromSeeAll = function(p6, p7, p8)
		-- upvalues: toImpressions (copy), checkSponsoredGamePreviewVideo (copy), send (copy), Parent (copy), HostFlagsModule (copy), DeviceIdsModule (copy)
		if p6 and #p6 ~= 0 then
			local Impressions = toImpressions(p6, p7)
			checkSponsoredGamePreviewVideo(Impressions, p8.eventContext)
			send(Impressions, p8.eventContext, {
				isGridTiles = p8.isGridTiles,
				fields = {
					seeAllFlag = 1,
					gameSetTypeId = p8.gameSortId,
					gameSetTargetId = p8.gameSetTargetId,
					pageId = p8.pageId,
					locale = require(Parent.Localization.createLocalizationStore).getLocalizationStore().getLocaleId(false),
					appliedFilters = p8.appliedFilters
				},
				mobileAdvertisingId = if HostFlagsModule().FFlagLuaAppGameImpressionsMobileAdsId then DeviceIdsModule.mobileAdvertisingId() else nil
			}, {}, 1)
			
			return
		end
	end
})