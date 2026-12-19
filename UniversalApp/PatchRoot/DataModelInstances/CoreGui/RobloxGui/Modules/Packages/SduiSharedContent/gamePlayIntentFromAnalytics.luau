local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local FindAnalyticsFieldInAncestorsModule = require(Parent.SduiBuilder.findAnalyticsFieldInAncestors)

return function(p1, p2, p3)
	-- upvalues: Parent (copy), FindAnalyticsFieldInAncestorsModule (copy)
	local CalculateRowPositionFieldsModule = require(Parent.DiscoveryAnalytics.calculateRowPositionFields)
	local PlaceId = p3.placeId
	local RootPlaceId = p3.rootPlaceId or PlaceId
	local CollectionPosition = nil
	local CollectionId = nil
	local ItemsPerRow = nil
	local StartRowNumber = nil
	local CollectionData = if p2.getCollectionData == nil then nil else p2:getCollectionData()
	
	if CollectionData then
		CollectionPosition = CollectionData.collectionPosition
		CollectionId = CollectionData.collectionId
		ItemsPerRow = CollectionData.itemsPerRow
		StartRowNumber = CollectionData.startRowNumber
	end
	local CollectionPosition1 = CollectionPosition or FindAnalyticsFieldInAncestorsModule("collectionIndex", p2)
	local CollectionId1 = CollectionId or FindAnalyticsFieldInAncestorsModule("collectionId", p2)
	local ItemPosition = FindAnalyticsFieldInAncestorsModule("itemPosition", p2, -1)
	local TopicDataPosition = FindAnalyticsFieldInAncestorsModule("topicDataPosition", p2, ItemPosition)
	local NativeAdData = FindAnalyticsFieldInAncestorsModule("nativeAdData", p2)
	
	if NativeAdData == nil then
		NativeAdData = FindAnalyticsFieldInAncestorsModule("adId", p2)
	end
	local RowPositionFieldsModule = if typeof(ItemPosition) == "number" and typeof(ItemsPerRow) == "number" and typeof(StartRowNumber) == "number" and ItemPosition ~= -1 and ItemsPerRow ~= -1 and StartRowNumber ~= -1 then CalculateRowPositionFieldsModule(ItemPosition, ItemsPerRow, StartRowNumber) else {}
	local GamePlaySessionType = FindAnalyticsFieldInAncestorsModule("gamePlaySessionType", p2)
	
	return {
		eventContext = tostring(FindAnalyticsFieldInAncestorsModule("eventContext", p2, "ExperienceTile")),
		placeId = PlaceId,
		rootPlaceId = RootPlaceId,
		sortIndex = if CollectionPosition1 then tostring(CollectionPosition1) else nil,
		sortEntryIndex = if typeof(ItemPosition) == "number" and ItemPosition ~= -1 then tostring(ItemPosition) else nil,
		referralSource = FindAnalyticsFieldInAncestorsModule("referralSource", p2),
		gameSetTypeId = if CollectionId1 then tostring(CollectionId1) else nil,
		gameSetTargetId = FindAnalyticsFieldInAncestorsModule("gameSetTargetId", p2),
		appliedFilters = p3.appliedFilters,
		topicDataPosition = if typeof(TopicDataPosition) == "number" and TopicDataPosition ~= -1 then TopicDataPosition else nil,
		nativeAdData = if NativeAdData == nil then nil else tostring(NativeAdData),
		pageName = p1.appPage,
		positionInRow = RowPositionFieldsModule.positionInRow,
		rowNumber = RowPositionFieldsModule.rowInSort,
		feedRowNumber = RowPositionFieldsModule.rowOnPage,
		heroUnitId = FindAnalyticsFieldInAncestorsModule("heroUnitId", p2),
		tileType = tostring(FindAnalyticsFieldInAncestorsModule("tileType", p2, "GameTile")),
		launchData = p3.launchData,
		gamePlaySessionType = if GamePlaySessionType == nil then nil else tostring(GamePlaySessionType)
	}
end