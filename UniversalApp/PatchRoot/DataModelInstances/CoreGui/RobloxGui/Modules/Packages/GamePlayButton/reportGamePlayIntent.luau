local Parent = script:FindFirstAncestor("GamePlayButton").Parent

return function(p1, PlaceId, p2)
	-- upvalues: Parent (copy)
	local LogGamePlayIntentFunction: (any, any) -> () = require(Parent.DiscoveryAnalytics.PlayIntentAnalytics).logGamePlayIntent
	local DiscoveryAnalyticsRequestsModule = require(Parent.DiscoveryAnalytics.Generated.DiscoveryAnalyticsRequests)
	local GamePlayIntent = p1.gamePlayIntent
	
	if GamePlayIntent == nil then
		local JoinData = p1.joinData
		LogGamePlayIntentFunction("PlayButton", {
			placeId = PlaceId,
			rootPlaceId = tonumber(p2),
			referralSource = p1.referralSource,
			universeId = p1.universeId,
			launchData = if JoinData and JoinData.launchData then JoinData.launchData else nil,
			tileType = if JoinData then JoinData.tileType else nil,
			nativeAdData = if JoinData then JoinData.nativeAdData else nil,
			actionType = p1.actionType
		})
		
		return
	end
	local PlaceId1 = GamePlayIntent.placeId
	local RootPlaceId = GamePlayIntent.rootPlaceId or PlaceId1
	
	if PlaceId1 == nil and RootPlaceId == nil then
		PlaceId1 = PlaceId
		RootPlaceId = p2
	end
	local NativeAdData = GamePlayIntent.nativeAdData
	
	if NativeAdData then
		DiscoveryAnalyticsRequestsModule.sendRecordSponsoredGameClick({ code = tostring(NativeAdData) })
	end
	LogGamePlayIntentFunction(GamePlayIntent.eventContext, {
		placeId = tostring(PlaceId1 or RootPlaceId),
		rootPlaceId = tonumber(RootPlaceId),
		universeId = tostring(p1.universeId),
		sortIndex = GamePlayIntent.sortIndex,
		sortEntryIndex = GamePlayIntent.sortEntryIndex,
		referralSource = GamePlayIntent.referralSource,
		gameSetTypeId = GamePlayIntent.gameSetTypeId,
		gameSetTargetId = GamePlayIntent.gameSetTargetId,
		appliedFilters = GamePlayIntent.appliedFilters,
		topicDataPosition = GamePlayIntent.topicDataPosition,
		nativeAdData = NativeAdData,
		pageName = GamePlayIntent.pageName,
		positionInRow = GamePlayIntent.positionInRow,
		rowNumber = GamePlayIntent.rowNumber,
		feedRowNumber = GamePlayIntent.feedRowNumber,
		heroUnitId = GamePlayIntent.heroUnitId,
		tileType = GamePlayIntent.tileType or "GameTile",
		launchData = GamePlayIntent.launchData,
		actionType = p1.actionType
	})
end