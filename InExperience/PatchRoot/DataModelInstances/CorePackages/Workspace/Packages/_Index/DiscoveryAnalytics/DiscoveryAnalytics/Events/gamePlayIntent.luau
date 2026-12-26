-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.5ms ]]

local HttpService = game:GetService("HttpService")
local AppStorageService = game:GetService("AppStorageService")
local TelemetryService = game:GetService("TelemetryService")
local DiscoveryAnalytics = script:FindFirstAncestor("DiscoveryAnalytics")
local Parent = DiscoveryAnalytics.Parent
local CryoModule = require(Parent.Cryo)
local GetPlatformTargetFunction = require(Parent.Analytics).getPlatformTarget
local TModule = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local FFlagLuaAppGamePlayIntentEventMobileAdsId = require(Parent.SharedFlags).FFlagLuaAppGamePlayIntentEventMobileAdsId
local FFlagTraversalHistoryDiscoveryTelemetry = require(Parent.SharedFlags).FFlagTraversalHistoryDiscoveryTelemetry
local FFlagLuaAppMigrateGameEventsTelemetryService = require(Parent.SharedFlags).FFlagLuaAppMigrateGameEventsTelemetryService
local FFlagLuaAppGameEventsTelemetryServiceShadowTraffic = require(Parent.SharedFlags).FFlagLuaAppGameEventsTelemetryServiceShadowTraffic
local FFlagLuaAppContinueSortInstantPlay = require(Parent.SharedFlags).FFlagLuaAppContinueSortInstantPlay
local FFlagEnableExperienceInviteCardJoinAnalytics = require(Parent.SharedFlags).FFlagEnableExperienceInviteCardJoinAnalytics
local LuaAppGamePlayIntentEventThrottlingHundredthsPercent = game:DefineFastInt("LuaAppGamePlayIntentEventThrottlingHundredthsPercent", 10000)
local LuaAppGamePlayIntentShadowThrottlingHundredthsPercent = game:DefineFastInt("LuaAppGamePlayIntentShadowThrottlingHundredthsPercent", 10000)
local ConstantsModule = require(DiscoveryAnalytics.Constants)
local Data = if FFlagLuaAppMigrateGameEventsTelemetryService then {
	eventName = "gamePlayIntent",
	description = "Fires when the user clicks on a Play Button",
	backends = { "EventIngest" },
	throttlingPercentage = LuaAppGamePlayIntentEventThrottlingHundredthsPercent,
	lastUpdated = { 26, 2, 4 }
} else nil
local Data1 = if FFlagLuaAppGameEventsTelemetryServiceShadowTraffic then {
	eventName = "gamePlayIntentShadow",
	description = "Shadow traffic for gamePlayIntent event recovery percentage",
	backends = { "EventIngest" },
	throttlingPercentage = LuaAppGamePlayIntentShadowThrottlingHundredthsPercent,
	lastUpdated = { 26, 3, 4 }
} else nil
local StrictInterfaceResult = TModule.strictInterface({
	placeId = TModule.union(TModule.string, TModule.number),
	rootPlaceId = TModule.union(TModule.number, TModule.string),
	referralSource = TModule.optional(TModule.string),
	sortIndex = TModule.optional(TModule.string),
	sortEntryIndex = TModule.optional(TModule.string),
	gameSetTypeId = TModule.optional(TModule.string),
	gameSetTargetId = TModule.optional(TModule.number),
	linkId = TModule.optional(TModule.union(TModule.string, TModule.number)),
	linkType = TModule.optional(TModule.string),
	linkStatus = TModule.optional(TModule.string),
	conversationId = TModule.optional(TModule.union(TModule.number, TModule.string)),
	joinAttemptId = TModule.optional(TModule.string),
	uid = TModule.optional(TModule.string),
	launchData = TModule.optional(TModule.string),
	pageName = TModule.optional(TModule.string)
})
local StrictInterfaceResult1 = TModule.strictInterface({
	placeId = TModule.union(TModule.string, TModule.number),
	rootPlaceId = TModule.union(TModule.number, TModule.string),
	referralSource = TModule.optional(TModule.string),
	universeId = TModule.string,
	launchData = TModule.optional(TModule.string),
	tileType = TModule.optional(TModule.string),
	nativeAdData = TModule.optional(TModule.string),
	pageName = TModule.optional(TModule.string),
	actionType = TModule.optional(TModule.string)
})
local StrictInterfaceResult2 = TModule.strictInterface({
	placeId = TModule.string,
	rootPlaceId = TModule.number,
	universeId = TModule.string,
	referralSource = TModule.optional(TModule.string),
	sortIndex = TModule.string,
	sortEntryIndex = TModule.string,
	gameSetTypeId = TModule.optional(TModule.string),
	gameSetTargetId = TModule.optional(TModule.number),
	appliedFilters = TModule.optional(TModule.string),
	topicDataPosition = TModule.optional(TModule.number),
	nativeAdData = TModule.optional(TModule.string),
	pageName = TModule.optional(TModule.string),
	positionInRow = TModule.optional(TModule.number),
	rowNumber = TModule.optional(TModule.number),
	feedRowNumber = TModule.optional(TModule.number),
	heroUnitId = TModule.optional(TModule.string),
	loadSource = TModule.optional(TModule.string),
	launchData = TModule.optional(TModule.string),
	sortSubId = TModule.optional(TModule.string),
	tileType = TModule.string,
	analyticsData = TModule.optional(TModule.table),
	actionType = TModule.optional(TModule.string)
})
local StrictInterfaceResult3 = TModule.strictInterface({
	placeId = TModule.string,
	rootPlaceId = TModule.number,
	universeId = TModule.string,
	sortEntryIndex = TModule.string,
	gameSetTypeId = TModule.string,
	sortIndex = TModule.string,
	rowOnPage = TModule.optional(TModule.number),
	topicDataPosition = TModule.optional(TModule.number),
	nativeAdData = TModule.optional(TModule.string),
	pageName = TModule.optional(TModule.string),
	launchData = TModule.optional(TModule.string),
	tileType = TModule.string,
	positionInRow = TModule.optional(TModule.number),
	rowNumber = TModule.optional(TModule.number),
	feedRowNumber = TModule.optional(TModule.number),
	actionType = TModule.optional(TModule.string)
})
local StrictInterfaceResult4 = TModule.strictInterface({
	placeId = TModule.string,
	rootPlaceId = TModule.number,
	joinAttemptId = TModule.optional(TModule.string),
	friendId = TModule.string,
	pageName = TModule.optional(TModule.string)
})
local StrictInterfaceResult5 = TModule.strictInterface({
	placeId = TModule.string,
	rootPlaceId = TModule.number,
	joinAttemptId = TModule.optional(TModule.string),
	friendId = TModule.string,
	pageName = TModule.optional(TModule.string)
})
local StrictInterfaceResult6 = TModule.strictInterface({
	placeId = TModule.string,
	rootPlaceId = TModule.number,
	joinAttemptId = TModule.optional(TModule.string),
	conversationId = TModule.optional(TModule.string),
	pageName = TModule.optional(TModule.string)
})
local StrictInterfaceResult7 = if FFlagEnableExperienceInviteCardJoinAnalytics then TModule.strictInterface({
	placeId = TModule.string,
	rootPlaceId = TModule.number,
	universeId = TModule.string,
	joinAttemptId = TModule.optional(TModule.string),
	conversationId = TModule.optional(TModule.string)
}) else nil
local StrictInterfaceResult8 = TModule.strictInterface({
	placeId = TModule.union(TModule.string, TModule.number),
	rootPlaceId = TModule.union(TModule.number, TModule.string),
	linkId = TModule.string,
	linkType = TModule.string,
	linkStatus = TModule.string,
	joinAttemptId = TModule.optional(TModule.string),
	pageName = TModule.optional(TModule.string)
})
local StrictInterfaceResult9 = TModule.strictInterface({
	friendId = TModule.string,
	pageName = TModule.string,
	placeId = TModule.optional(TModule.string),
	rootPlaceId = TModule.optional(TModule.string),
	joinAttemptId = TModule.string
})
local StrictInterfaceResult10 = TModule.strictInterface({
	placeId = TModule.string,
	rootPlaceId = TModule.number,
	universeId = TModule.string,
	referralSource = TModule.string,
	sortIndex = TModule.string,
	sortEntryIndex = TModule.string,
	gameSetTypeId = TModule.string,
	gameSetTargetId = TModule.optional(TModule.number),
	topicDataPosition = TModule.optional(TModule.number),
	nativeAdData = TModule.optional(TModule.string),
	pageName = TModule.optional(TModule.string),
	tileType = TModule.string,
	actionType = TModule.optional(TModule.string)
})
local StrictInterfaceResult11 = if FFlagTraversalHistoryDiscoveryTelemetry then TModule.strictInterface({
	placeId = TModule.string,
	universeId = TModule.string,
	sortEntryIndex = TModule.string,
	pageName = TModule.optional(TModule.string)
}) else nil
local Map = {
	PlayButton = StrictInterfaceResult1,
	[ConstantsModule.Context.ExperienceTile] = StrictInterfaceResult2,
	[ConstantsModule.Context.SearchExperienceTile] = StrictInterfaceResult3,
	[ConstantsModule.Context.PeopleListInHomePage] = StrictInterfaceResult4,
	[ConstantsModule.Context.GamePlayIntentInPlacesList] = StrictInterfaceResult5,
	shareLinks = StrictInterfaceResult8,
	PlayGameFromPlayTogether = StrictInterfaceResult,
	PlayGameFromLinkCard = StrictInterfaceResult6,
	[ConstantsModule.Context.ChatInviteCard] = if FFlagEnableExperienceInviteCardJoinAnalytics then StrictInterfaceResult7 else nil,
	[ConstantsModule.Context.PlayerContextualMenu] = StrictInterfaceResult9,
	[ConstantsModule.Context.HoldToPlayLauncher] = StrictInterfaceResult10,
	[ConstantsModule.Context.InExpHistoryTile] = if FFlagTraversalHistoryDiscoveryTelemetry then StrictInterfaceResult11 else nil,
	[ConstantsModule.Context.InstantPlay] = if FFlagLuaAppContinueSortInstantPlay then StrictInterfaceResult2 else nil
}

local function addMobileAdvertisingIdToEventParams(p1) --[[ Line: 225 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: AppStorageService (copy)
	local MobileAdvertisingIdItem = AppStorageService:GetItem("MobileAdvertisingId")
	
	if MobileAdvertisingIdItem and MobileAdvertisingIdItem ~= "" then
		p1.mobileAdvertisingId = MobileAdvertisingIdItem
	end
end

return function(p1, EventContext, JoinResult)
	-- upvalues: Map (copy), DiscoveryEventErrorLogger (copy), HttpService (copy), FFlagLuaAppGamePlayIntentEventMobileAdsId (copy), AppStorageService (copy), FFlagLuaAppMigrateGameEventsTelemetryService (copy), CryoModule (copy), TelemetryService (copy), Data (ref), GetPlatformTargetFunction (copy), FFlagLuaAppGameEventsTelemetryServiceShadowTraffic (copy), Data1 (ref), addMobileAdvertisingIdToEventParams (copy)
	if Map[EventContext] == nil then
		DiscoveryEventErrorLogger.reportError("GamePlayIntentMissingInterface", `Missing interface for eventContext {EventContext} to type check gamePlayIntent event parameters`, { eventContext = EventContext })
	else
		local v1, v2 = Map[EventContext](JoinResult)
		
		if not v1 then
			DiscoveryEventErrorLogger.reportError("GamePlayIntentInvalidInterface", v2)
		end
	end
	local AnalyticsData = JoinResult.analyticsData
	
	if not JoinResult.interactionUuid then
		JoinResult.interactionUuid = HttpService:GenerateGUID(false)
	end
	if not JoinResult.contentType then
		JoinResult.contentType = "Game"
	end
	if not JoinResult.actionType then
		JoinResult.actionType = "PlayButtonClick"
	end
	if FFlagLuaAppGamePlayIntentEventMobileAdsId then
		addMobileAdvertisingIdToEventParams(JoinResult)
	end
	if FFlagLuaAppMigrateGameEventsTelemetryService then
		local JoinResult1 = {
			placeId = JoinResult.placeId,
			rootPlaceId = JoinResult.rootPlaceId,
			universeId = JoinResult.universeId,
			referralSource = JoinResult.referralSource,
			sortIndex = JoinResult.sortIndex,
			sortEntryIndex = JoinResult.sortEntryIndex,
			gameSetTypeId = JoinResult.gameSetTypeId,
			gameSetTargetId = JoinResult.gameSetTargetId,
			linkId = JoinResult.linkId,
			linkType = JoinResult.linkType,
			linkStatus = JoinResult.linkStatus,
			conversationId = JoinResult.conversationId,
			joinAttemptId = JoinResult.joinAttemptId,
			friendId = JoinResult.friendId,
			pageName = JoinResult.pageName,
			rowOnPage = JoinResult.rowOnPage,
			appliedFilters = JoinResult.appliedFilters,
			topicDataPosition = JoinResult.topicDataPosition,
			nativeAdData = JoinResult.nativeAdData,
			interactionUuid = JoinResult.interactionUuid,
			contentType = JoinResult.contentType,
			actionType = JoinResult.actionType,
			positionInRow = JoinResult.positionInRow,
			rowNumber = JoinResult.rowNumber,
			feedRowNumber = JoinResult.feedRowNumber,
			heroUnitId = JoinResult.heroUnitId,
			mobileAdvertisingId = if FFlagLuaAppGamePlayIntentEventMobileAdsId then JoinResult.mobileAdvertisingId else nil,
			loadSource = JoinResult.loadSource,
			launchData = if JoinResult.launchData then JoinResult.launchData else nil,
			sortSubId = JoinResult.sortSubId,
			tileType = JoinResult.tileType
		}
		
		if AnalyticsData then
			JoinResult1 = CryoModule.Dictionary.join(AnalyticsData, JoinResult1)
		end
		TelemetryService:LogEvent(Data, {
			eventContext = EventContext,
			standardizedFields = {
				Enum.TelemetryStandardizedField.AddSessionInfo,
				Enum.TelemetryStandardizedField.AddOsInfo
			},
			customFields = JoinResult1,
			legacyOverrideTargetForEventIngest = GetPlatformTargetFunction()
		})
	else
		local JoinResult2 = {
			placeId = JoinResult.placeId,
			rootPlaceId = JoinResult.rootPlaceId,
			universeId = JoinResult.universeId,
			referralSource = JoinResult.referralSource,
			sortIndex = JoinResult.sortIndex,
			sortEntryIndex = JoinResult.sortEntryIndex,
			gameSetTypeId = JoinResult.gameSetTypeId,
			gameSetTargetId = JoinResult.gameSetTargetId,
			linkId = JoinResult.linkId,
			linkType = JoinResult.linkType,
			linkStatus = JoinResult.linkStatus,
			conversationId = JoinResult.conversationId,
			joinAttemptId = JoinResult.joinAttemptId,
			friendId = JoinResult.friendId,
			pageName = JoinResult.pageName,
			rowOnPage = JoinResult.rowOnPage,
			appliedFilters = JoinResult.appliedFilters,
			topicDataPosition = JoinResult.topicDataPosition,
			nativeAdData = JoinResult.nativeAdData,
			interactionUuid = JoinResult.interactionUuid,
			contentType = JoinResult.contentType,
			actionType = JoinResult.actionType,
			positionInRow = JoinResult.positionInRow,
			rowNumber = JoinResult.rowNumber,
			feedRowNumber = JoinResult.feedRowNumber,
			heroUnitId = JoinResult.heroUnitId,
			mobileAdvertisingId = if FFlagLuaAppGamePlayIntentEventMobileAdsId then JoinResult.mobileAdvertisingId else nil,
			loadSource = JoinResult.loadSource,
			launchData = if JoinResult.launchData then JoinResult.launchData else nil,
			sortSubId = JoinResult.sortSubId,
			tileType = JoinResult.tileType
		}
		
		if AnalyticsData then
			JoinResult2 = CryoModule.Dictionary.join(AnalyticsData, JoinResult2)
		end
		p1:sendEventDeferred(EventContext, "gamePlayIntent", JoinResult2)
	end
	if FFlagLuaAppGameEventsTelemetryServiceShadowTraffic then
		TelemetryService:LogEvent(Data1, {
			eventContext = EventContext,
			standardizedFields = {
				Enum.TelemetryStandardizedField.AddSessionInfo,
				Enum.TelemetryStandardizedField.AddOsInfo
			},
			customFields = {
				placeId = JoinResult.placeId,
				rootPlaceId = JoinResult.rootPlaceId,
				universeId = JoinResult.universeId,
				referralSource = JoinResult.referralSource,
				sortIndex = JoinResult.sortIndex,
				sortEntryIndex = JoinResult.sortEntryIndex,
				gameSetTypeId = JoinResult.gameSetTypeId,
				gameSetTargetId = JoinResult.gameSetTargetId,
				linkId = JoinResult.linkId,
				linkType = JoinResult.linkType,
				linkStatus = JoinResult.linkStatus,
				conversationId = JoinResult.conversationId,
				joinAttemptId = JoinResult.joinAttemptId,
				friendId = JoinResult.friendId,
				pageName = JoinResult.pageName,
				rowOnPage = JoinResult.rowOnPage,
				appliedFilters = JoinResult.appliedFilters,
				topicDataPosition = JoinResult.topicDataPosition,
				nativeAdData = JoinResult.nativeAdData,
				interactionUuid = JoinResult.interactionUuid,
				contentType = JoinResult.contentType,
				actionType = JoinResult.actionType,
				positionInRow = JoinResult.positionInRow,
				rowNumber = JoinResult.rowNumber,
				feedRowNumber = JoinResult.feedRowNumber,
				heroUnitId = JoinResult.heroUnitId,
				mobileAdvertisingId = if FFlagLuaAppGamePlayIntentEventMobileAdsId then JoinResult.mobileAdvertisingId else nil,
				loadSource = JoinResult.loadSource,
				launchData = if JoinResult.launchData then JoinResult.launchData else nil,
				sortSubId = JoinResult.sortSubId,
				tileType = JoinResult.tileType
			},
			legacyOverrideTargetForEventIngest = GetPlatformTargetFunction()
		})
	end
end