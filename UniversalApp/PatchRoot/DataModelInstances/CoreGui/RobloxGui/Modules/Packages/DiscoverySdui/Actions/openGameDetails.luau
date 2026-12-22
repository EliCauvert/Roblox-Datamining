local Parent = script:FindFirstAncestor("DiscoverySdui").Parent
local GetInputStoreModule = require(Parent.Adaptivity.Input.getInputStore)
local CryoModule = require(Parent.Cryo)
local TypedCryoModule = require(Parent.TypedCryo.TypedCryo)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local FindAnalyticsFieldInAncestorsModule = require(Parent.SduiBuilder.findAnalyticsFieldInAncestors)
local SafeParseBooleanModule = require(Parent.SduiBuilder.safeParseBoolean)
local CalculateRowPositionFieldsModule = require(Parent.DiscoveryAnalytics.calculateRowPositionFields)
local FilterAndStringifyAnalyticsDataModule = require(script.Parent.Parent.Analytics.filterAndStringifyAnalyticsData)
local SduiCounterName = require(Parent.SduiBuilder.SduiErrors).SduiCounterName
local Frozen = table.freeze({})

return {
	handle = function(p1, p2, p3, _, _)
		-- upvalues: Parent (copy), GetInputStoreModule (copy), SduiCounterName (copy), FindAnalyticsFieldInAncestorsModule (copy), SafeParseBooleanModule (copy), CryoModule (copy), Frozen (copy), CalculateRowPositionFieldsModule (copy), FilterAndStringifyAnalyticsDataModule (copy), TypedCryoModule (copy), GetRuntimeHostFunction (copy)
		local DiscoveryAnalyticsRequestsModule = require(Parent.DiscoveryAnalytics.Generated.DiscoveryAnalyticsRequests)
		local ReportOpenGameDetailFromGameDetailFunction: (any, any, any, any, any, any, any, any) -> () = require(Parent.DiscoveryAnalytics.CommonGameAnalytics).reportOpenGameDetailFromGameDetail
		local ReportOpenGameDetailWithIdFunction: (any, any, any, any, any, any, any, any, any, any, any, any, any, any, any, any, any, any, any, any, any, any, any) -> () = require(Parent.DiscoveryAnalytics.CommonGameAnalytics).reportOpenGameDetailWithId
		local Logger = p3.dependencies.logger
		local InputStoreModule = GetInputStoreModule()
		Logger.reportCounter(SduiCounterName.OpenGameDetailsAction, { name = InputStoreModule.getLastInput(false) }, true)
		local UniverseId = p1.universeId or FindAnalyticsFieldInAncestorsModule("universeId", p2)
		local ItemPosition = FindAnalyticsFieldInAncestorsModule("itemPosition", p2)
		local SafeParseBooleanModuleResult = SafeParseBooleanModule(FindAnalyticsFieldInAncestorsModule("adFlag", p2, false) or false, p3, p2)
		local NativeAdData = FindAnalyticsFieldInAncestorsModule("nativeAdData", p2)
		
		if NativeAdData == nil then
			NativeAdData = FindAnalyticsFieldInAncestorsModule("adId", p2)
		end
		local config = {
			placeId = p1.placeId or FindAnalyticsFieldInAncestorsModule("placeId", p2),
			itemPosition = ItemPosition,
			totalNumberOfItems = FindAnalyticsFieldInAncestorsModule("totalNumberOfItems", p2),
			collectionIndex = FindAnalyticsFieldInAncestorsModule("collectionIndex", p2),
			gameSetTargetId = FindAnalyticsFieldInAncestorsModule("gameSetTargetId", p2),
			adId = NativeAdData,
			appliedFilters = FindAnalyticsFieldInAncestorsModule("appliedFilters", p2),
			topicDataPosition = FindAnalyticsFieldInAncestorsModule("topicDataPosition", p2, ItemPosition),
			heroUnitId = FindAnalyticsFieldInAncestorsModule("heroUnitId", p2),
			tileType = FindAnalyticsFieldInAncestorsModule("tileType", p2),
			hostUniverseId = FindAnalyticsFieldInAncestorsModule("hostUniverseId", p2)
		}
		local PlaceIdOverride = p1.placeIdOverride
		local JoinResult = CryoModule.Dictionary.join(p1.experienceJoinData or Frozen, { nativeAdData = config.adId, tileType = config.tileType })
		local NavigationUniverseId = FindAnalyticsFieldInAncestorsModule("navigationUniverseId", p2, UniverseId)
		local CollectionPosition = nil
		local CollectionId = nil
		local TotalNumberOfItems = nil
		local ItemsPerRow = nil
		local StartRowNumber = nil
		local CollectionData = p2.getCollectionData and p2:getCollectionData() or nil
		
		if CollectionData then
			CollectionPosition = CollectionData.collectionPosition
			CollectionId = CollectionData.collectionId
			TotalNumberOfItems = CollectionData.totalNumberOfItems
			ItemsPerRow = CollectionData.itemsPerRow
			StartRowNumber = CollectionData.startRowNumber
		end
		local CollectionPosition1 = CollectionPosition or config.collectionIndex
		local CollectionId1 = CollectionId or FindAnalyticsFieldInAncestorsModule("collectionId", p2)
		local TotalNumberOfItems1 = TotalNumberOfItems or config.totalNumberOfItems
		local Number: number = tonumber(FindAnalyticsFieldInAncestorsModule("seeAllFlag", p2)) or 0
		
		if SafeParseBooleanModuleResult and config.adId then
			DiscoveryAnalyticsRequestsModule.sendRecordSponsoredGameClick({ code = tostring(config.adId) })
		end
		local RowPositionFieldsModule = CalculateRowPositionFieldsModule(ItemPosition, ItemsPerRow, StartRowNumber)
		local SortSubId = FindAnalyticsFieldInAncestorsModule("sortSubId", p2)
		local FilterAndStringifyAnalyticsDataModuleResult = FilterAndStringifyAnalyticsDataModule(TypedCryoModule.Dictionary.join(CollectionData or Frozen, p2.ancestorAnalyticsData or Frozen, p2.analyticsData or Frozen))
		
		if p1.inheritReferralSession == true then
			ReportOpenGameDetailFromGameDetailFunction(if PlaceIdOverride then PlaceIdOverride else config.placeId, config.itemPosition, TotalNumberOfItems1, SafeParseBooleanModuleResult, config.adId, tostring(UniverseId), p3.appPage, config.hostUniverseId)
		else
			ReportOpenGameDetailWithIdFunction(if PlaceIdOverride then PlaceIdOverride else config.placeId, tostring(CollectionId1), config.gameSetTargetId, CollectionPosition1, config.itemPosition, TotalNumberOfItems1, SafeParseBooleanModuleResult, config.adId, tostring(UniverseId), p3.appPage, tostring(NavigationUniverseId), config.appliedFilters, config.topicDataPosition, true, RowPositionFieldsModule.positionInRow, RowPositionFieldsModule.rowInSort, RowPositionFieldsModule.rowOnPage, config.heroUnitId, nil, config.tileType, if SortSubId then tostring(SortSubId) else nil, FilterAndStringifyAnalyticsDataModuleResult, Number)
		end
		GetRuntimeHostFunction().navigation.navigate("ExperienceDetail", {
			universeId = tostring(NavigationUniverseId),
			index = ItemPosition,
			placeIdOverride = PlaceIdOverride,
			experienceJoinData = JoinResult
		})
		Logger.reportCounter(SduiCounterName.OpenGameDetailsActionFinish, { name = InputStoreModule.getLastInput(false) }, true)
	end
}