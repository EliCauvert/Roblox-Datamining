local HttpService = game:GetService("HttpService")
local Parent = script.Parent.Parent
local ConstantsModule = require(Parent.Common.Constants)
local DependenciesModule = require(Parent.dependencies)
local Parent1 = Parent.Parent
local React = DependenciesModule.React
local UseSelectorFunction = DependenciesModule.Hooks.useSelector
local GetDeepValueFunction = DependenciesModule.SocialLibraries.Dictionary.getDeepValue
local FormatRecommendationContextTypeFunction = DependenciesModule.SocialLuaAnalytics.Analytics.Formatters.formatRecommendationContextType
local BuildUserSeenCollectionPayloadFunction = DependenciesModule.SocialLuaAnalytics.Analytics.buildUserSeenCollectionPayload
local RepeatValueFunction = DependenciesModule.SocialLuaAnalytics.Analytics.Formatters.repeatValue
local DataHydrationModule = require(Parent1.DataHydration)
local ImpressionsModule = require(Parent1.Impressions)
local SharedFlagsModule = require(Parent1.SharedFlags)
local EventNamesModule = require(script.Parent.EventNames)
local GetFriendStatusModule = require(script.Parent.getFriendStatus)
local UseBatchedImpressionsFunction = ImpressionsModule.useBatchedImpressions
local FIntUserSeenCollectionBatchTimeMs = SharedFlagsModule.FIntUserSeenCollectionBatchTimeMs
local FFlagLuaAppUserSeenCollectionUnifiedFields = SharedFlagsModule.FFlagLuaAppUserSeenCollectionUnifiedFields
local FFlagLuaAppEnableSduiHomePage = SharedFlagsModule.FFlagLuaAppEnableSduiHomePage
local FFlagPYMKCarouselStableSelectorsModule = require(Parent.Flags.FFlagPYMKCarouselStableSelectors)
local FFlagPymkCarouselExtendProps = SharedFlagsModule.FFlagPymkCarouselExtendProps
local Frozen = table.freeze({})
local GetResult = DataHydrationModule.Presence.PresenceStore.get()
local GetResult1 = DataHydrationModule.Friends.FriendsStore.get()

local function _(p1)
	-- upvalues: GetResult1 (copy)
	local FriendshipStatus = GetResult1.GetFriendshipStatus(p1, { skipFetch = true })
	
	return if FriendshipStatus then FriendshipStatus.data(false) else nil
end

return function(Callback, p1)
	-- upvalues: FFlagLuaAppEnableSduiHomePage (copy), UseSelectorFunction (copy), GetDeepValueFunction (copy), ConstantsModule (copy), FFlagPYMKCarouselStableSelectorsModule (copy), Frozen (copy), React (copy), BuildUserSeenCollectionPayloadFunction (copy), EventNamesModule (copy), FFlagLuaAppUserSeenCollectionUnifiedFields (copy), HttpService (copy), RepeatValueFunction (copy), GetResult (copy), GetFriendStatusModule (copy), GetResult1 (copy), FFlagPymkCarouselExtendProps (copy), FormatRecommendationContextTypeFunction (copy), UseBatchedImpressionsFunction (copy), FIntUserSeenCollectionBatchTimeMs (copy)
	local UseSelectorResult = if FFlagLuaAppEnableSduiHomePage then nil else UseSelectorFunction(function(p2)
		-- upvalues: GetDeepValueFunction (upval), ConstantsModule (upval), FFlagPYMKCarouselStableSelectorsModule (upval), Frozen (upval)
		local DeepValue = GetDeepValueFunction(p2, string.format("%s.Friends.recommendations.hasIncomingFriendRequest", ConstantsModule.RODUX_KEY))
		
		if not DeepValue then
			if FFlagPYMKCarouselStableSelectorsModule then
				return Frozen
			end
			DeepValue = {}
		end
		return DeepValue
	end)
	local UseBatchedImpressionsResult = UseBatchedImpressionsFunction({
		batchTimeMs = FIntUserSeenCollectionBatchTimeMs,
		mapItem = React.useCallback(function(UserId, p2, p3)
			-- upvalues: GetResult (upval), GetFriendStatusModule (upval), GetResult1 (upval), FFlagPymkCarouselExtendProps (upval), FFlagLuaAppEnableSduiHomePage (upval), UseSelectorResult (ref), FormatRecommendationContextTypeFunction (upval)
			if p3 and not p3.isButtonTile and not p3.isTooltip then
				local DataResult = GetResult.GetPresenceByUserId(tostring(UserId), { skipFetch = true }).data(false) or {}
				local FriendshipStatus = GetResult1.GetFriendshipStatus(UserId, { skipFetch = true })
				
				return {
					isRecommendation = true,
					userId = UserId,
					index = p3.absolutePosition or p2,
					presence = DataResult.userPresenceType or "Offline",
					friendStatus = GetFriendStatusModule(if FriendshipStatus then FriendshipStatus.data(false) else nil, if FFlagPymkCarouselExtendProps then if FFlagLuaAppEnableSduiHomePage or p3.hasIncomingFriendRequest ~= nil then p3.hasIncomingFriendRequest else UseSelectorResult[UserId] elseif FFlagLuaAppEnableSduiHomePage then p3.hasIncomingFriendRequest else UseSelectorResult[UserId]),
					recommendationContextType = if p3.recommendationContextType then FormatRecommendationContextTypeFunction(p3.recommendationContextType) else "None",
					recommendationRank = p3.recommendationRank or -1,
					universeId = if DataResult.universeId == nil or tostring(DataResult.universeId) == "" then -1 else DataResult.universeId
				}
			else
				return nil
			end
		end, { UseSelectorResult }),
		onFlush = React.useCallback(function(p2, p3)
			-- upvalues: BuildUserSeenCollectionPayloadFunction (upval), Callback (copy), EventNamesModule (upval), FFlagLuaAppUserSeenCollectionUnifiedFields (upval), HttpService (upval), p1 (copy), RepeatValueFunction (upval)
			local UserSeenCollectionPayload = BuildUserSeenCollectionPayloadFunction(p2, p3)
			Callback(EventNamesModule.UserSeenCollection, {
				userId = UserSeenCollectionPayload.userIds,
				absolutePosition = UserSeenCollectionPayload.absolutePositions,
				presence = UserSeenCollectionPayload.presences,
				recommendationRank = UserSeenCollectionPayload.recommendationRanks,
				friendStatus = UserSeenCollectionPayload.friendStatuses,
				recommendationContextType = UserSeenCollectionPayload.recommendationContextTypes,
				isRecommendation = UserSeenCollectionPayload.isRecommendations,
				universeId = UserSeenCollectionPayload.universeIds,
				tileCount = UserSeenCollectionPayload.tileCount,
				sessionEventCount = UserSeenCollectionPayload.sessionEventCount,
				contentType = if FFlagLuaAppUserSeenCollectionUnifiedFields then UserSeenCollectionPayload.contentType else nil,
				interactionUuid = if FFlagLuaAppUserSeenCollectionUnifiedFields then HttpService:GenerateGUID(false) else nil,
				collectionId = if FFlagLuaAppUserSeenCollectionUnifiedFields and p1 then p1.collectionId else nil,
				collectionPosition = if FFlagLuaAppUserSeenCollectionUnifiedFields and p1 then p1.collectionPosition else nil,
				positionsInRow = if FFlagLuaAppUserSeenCollectionUnifiedFields then UserSeenCollectionPayload.absolutePositions else nil,
				rowNumbers = if FFlagLuaAppUserSeenCollectionUnifiedFields then RepeatValueFunction(1, UserSeenCollectionPayload.tileCount) else nil,
				feedRowNumbers = if FFlagLuaAppUserSeenCollectionUnifiedFields and p1 and p1.feedRowNumber then RepeatValueFunction(p1.feedRowNumber, UserSeenCollectionPayload.tileCount) else nil,
				totalNumberOfItems = if FFlagLuaAppUserSeenCollectionUnifiedFields and p1 then p1.totalNumberOfItems else nil
			})
		end, {
			Callback,
			if FFlagLuaAppUserSeenCollectionUnifiedFields and p1 then p1.collectionId else nil,
			if FFlagLuaAppUserSeenCollectionUnifiedFields and p1 then p1.collectionPosition else nil,
			if FFlagLuaAppUserSeenCollectionUnifiedFields and p1 then p1.feedRowNumber else nil,
			if FFlagLuaAppUserSeenCollectionUnifiedFields and p1 then p1.totalNumberOfItems else nil
		})
	})
	
	return React.useMemo(function()
		-- upvalues: UseBatchedImpressionsResult (copy)
		return {
			addTileToCollection = UseBatchedImpressionsResult.addImpression
		}
	end, { UseBatchedImpressionsResult.addImpression })
end