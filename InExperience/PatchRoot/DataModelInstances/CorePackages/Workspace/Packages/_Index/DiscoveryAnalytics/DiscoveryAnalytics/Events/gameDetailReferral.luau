-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.1ms ]]

local HttpService = game:GetService("HttpService")
local AppStorageService = game:GetService("AppStorageService")
local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local CryoModule = require(Parent.Cryo)
local GetPlatformTargetFunction = require(Parent.Analytics).getPlatformTarget
local TModule = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local FFlagEnableTopSongsSort = require(Parent.SharedFlags).FFlagEnableTopSongsSort
local FFlagLuaAppGameDetailEventMobileAdsId = require(Parent.SharedFlags).FFlagLuaAppGameDetailEventMobileAdsId
local FFlagLuaAppMigrateGameEventsTelemetryService = require(Parent.SharedFlags).FFlagLuaAppMigrateGameEventsTelemetryService
local FFlagLuaAppGameEventsTelemetryServiceShadowTraffic = require(Parent.SharedFlags).FFlagLuaAppGameEventsTelemetryServiceShadowTraffic
local LuaAppGameDetailReferralEventThrottlingHundredthsPercent = game:DefineFastInt("LuaAppGameDetailReferralEventThrottlingHundredthsPercent", 10000)
local LuaAppGameDetailReferralShadowThrottlingHundredthsPercent = game:DefineFastInt("LuaAppGameDetailReferralShadowThrottlingHundredthsPercent", 10000)
local Data = if FFlagLuaAppMigrateGameEventsTelemetryService then {
	eventName = "gameDetailReferral",
	description = "Fires when the user navigates to game details",
	backends = { "EventIngest" },
	throttlingPercentage = LuaAppGameDetailReferralEventThrottlingHundredthsPercent,
	lastUpdated = { 26, 2, 4 }
} else nil
local Data1 = if FFlagLuaAppGameEventsTelemetryServiceShadowTraffic then {
	eventName = "gameDetailReferralShadow",
	description = "Shadow traffic for gameDetailReferral event recovery percentage",
	backends = { "EventIngest" },
	throttlingPercentage = LuaAppGameDetailReferralShadowThrottlingHundredthsPercent,
	lastUpdated = { 26, 3, 4 }
} else nil
local StrictInterfaceResult = TModule.strictInterface({
	pg = TModule.string,
	universeId = TModule.union(TModule.string, TModule.number),
	navigationUniverseId = TModule.optional(TModule.string),
	pos = TModule.optional(TModule.number),
	pid = TModule.optional(TModule.union(TModule.number, TModule.string)),
	sortPos = TModule.optional(TModule.number),
	ad = TModule.optional(TModule.string),
	isAd = TModule.optional(TModule.boolean),
	nativeAdData = TModule.optional(TModule.string),
	gameSetTargetId = TModule.optional(TModule.number),
	gameSetTypeId = TModule.optional(TModule.string),
	tis = TModule.optional(TModule.number),
	refId = TModule.optional(TModule.string),
	src = TModule.optional(TModule.string),
	friendId = TModule.optional(TModule.string),
	position = TModule.optional(TModule.number),
	absolutePosition = TModule.optional(TModule.number),
	fromWhere = TModule.optional(TModule.string),
	locale = TModule.optional(TModule.string),
	conversationId = TModule.optional(TModule.number),
	shareLinkType = TModule.optional(TModule.string),
	shareLinkId = TModule.optional(TModule.string),
	rowOnPage = TModule.optional(TModule.number),
	appliedFilters = TModule.optional(TModule.string),
	topicDataPosition = TModule.optional(TModule.number),
	refSongId = if FFlagEnableTopSongsSort then TModule.optional(TModule.string) else nil,
	isSdui = TModule.optional(TModule.boolean),
	contentType = TModule.optional(TModule.string),
	actionType = TModule.optional(TModule.string),
	interactionUuid = TModule.optional(TModule.string),
	positionInRow = TModule.optional(TModule.number),
	rowNumber = TModule.optional(TModule.number),
	heroUnitId = TModule.optional(TModule.string),
	loadSource = TModule.optional(TModule.string),
	tileType = TModule.optional(TModule.string),
	sortSubId = TModule.optional(TModule.string),
	analyticsData = TModule.optional(TModule.table),
	seeAllFlag = TModule.optional(TModule.number)
})

local function addMobileAdvertisingIdToEventParams(JoinResult) --[[ Line: 88 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: AppStorageService (copy)
	local MobileAdvertisingIdItem = AppStorageService:GetItem("MobileAdvertisingId")
	
	if MobileAdvertisingIdItem and MobileAdvertisingIdItem ~= "" then
		JoinResult.mobileAdvertisingId = MobileAdvertisingIdItem
	end
end

return function(p1, EventContext, Tbl)
	-- upvalues: StrictInterfaceResult (copy), DiscoveryEventErrorLogger (copy), HttpService (copy), FFlagLuaAppGameDetailEventMobileAdsId (copy), AppStorageService (copy), CryoModule (copy), FFlagLuaAppMigrateGameEventsTelemetryService (copy), TelemetryService (copy), Data (ref), GetPlatformTargetFunction (copy), FFlagLuaAppGameEventsTelemetryServiceShadowTraffic (copy), Data1 (ref), addMobileAdvertisingIdToEventParams (copy)
	local StrictInterfaceResultResult, StrictInterfaceResultResult2 = StrictInterfaceResult(Tbl)
	
	if not StrictInterfaceResultResult then
		DiscoveryEventErrorLogger.reportError("GameDetailReferralInvalidInterface", StrictInterfaceResultResult2)
	end
	if not Tbl.interactionUuid then
		Tbl.interactionUuid = HttpService:GenerateGUID(false)
	end
	if not Tbl.contentType then
		Tbl.contentType = "Game"
	end
	if not Tbl.actionType then
		Tbl.actionType = "OpenGameDetails"
	end
	if FFlagLuaAppGameDetailEventMobileAdsId then
		addMobileAdvertisingIdToEventParams(Tbl)
	end
	if Tbl.analyticsData then
		Tbl = CryoModule.Dictionary.join(Tbl.analyticsData, Tbl, { analyticsData = CryoModule.None })
	end
	if FFlagLuaAppMigrateGameEventsTelemetryService then
		Tbl.isSdui = if Tbl.isSdui == true then "true" elseif Tbl.isSdui == false then "false" else nil
		Tbl.isAd = if Tbl.isAd == true then "true" elseif Tbl.isAd == false then "false" else nil
		TelemetryService:LogEvent(Data, {
			eventContext = EventContext,
			standardizedFields = {
				Enum.TelemetryStandardizedField.AddSessionInfo,
				Enum.TelemetryStandardizedField.AddOsInfo
			},
			customFields = Tbl,
			legacyOverrideTargetForEventIngest = GetPlatformTargetFunction()
		})
	else
		p1:sendEventDeferred(EventContext, "gameDetailReferral", Tbl)
	end
	if FFlagLuaAppGameEventsTelemetryServiceShadowTraffic then
		local Copy = table.clone(Tbl)
		Copy.isSdui = if Copy.isSdui == true then "true" elseif Copy.isSdui == false then "false" else Copy.isSdui
		Copy.isAd = if Copy.isAd == true then "true" elseif Copy.isAd == false then "false" else Copy.isAd
		TelemetryService:LogEvent(Data1, {
			eventContext = EventContext,
			standardizedFields = {
				Enum.TelemetryStandardizedField.AddSessionInfo,
				Enum.TelemetryStandardizedField.AddOsInfo
			},
			customFields = Copy,
			legacyOverrideTargetForEventIngest = GetPlatformTargetFunction()
		})
	end
end