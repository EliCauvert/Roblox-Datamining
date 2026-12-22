local DiscoveryAnalytics = script:FindFirstAncestor("DiscoveryAnalytics")
local Parent = DiscoveryAnalytics.Parent
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local GetPlatformTargetModule = require(Parent.TelemetryFields.getPlatformTarget)
local TelemetrySinkCheckModule = require(Parent.Dev.HostDev.telemetrySinkCheck)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
local BackToTopAnalyticsModule = require(DiscoveryAnalytics.Events.BackToTopAnalytics)
local CommonGameAnalyticsModule = require(DiscoveryAnalytics.CommonGameAnalytics)
local FeedItemRowDataAnalyticsModule = require(DiscoveryAnalytics.Events.FeedItemRowDataAnalytics)
local GameImpressionCountsAnalyticsModule = require(DiscoveryAnalytics.Events.GameImpressionCountsAnalytics)
local GameImpressionsAnalyticsModule = require(DiscoveryAnalytics.Events.GameImpressionsAnalytics)
local BackToTopTelemetryModule = require(script.Parent.Generated.BackToTopTelemetry)
local FeedItemRowDataTelemetryModule = require(script.Parent.Generated.FeedItemRowDataTelemetry)
local GameDetailReferralTelemetryModule = require(script.Parent.Generated.GameDetailReferralTelemetry)
local GamesPageInteractionTelemetryModule = require(script.Parent.Generated.GamesPageInteractionTelemetry)
local v1 = nil
BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy)
	v1 = Callback()
end)

local function eventNames()
	-- upvalues: v1 (ref)
	local EventNames = {}
	
	for _, value in v1.recorded.telemetry do
		if value.method == "LogEvent" then
			table.insert(EventNames, value.config.eventName)
		end
	end
	return EventNames
end

DescribeFunction("reportOpenGameDetailWithId", function()
	-- upvalues: ItFunction (copy), CommonGameAnalyticsModule (copy), ExpectFunction (copy), eventNames (copy), GameDetailReferralTelemetryModule (copy), v1 (ref), TelemetrySinkCheckModule (copy)
	ItFunction("SHOULD send gameDetailReferral with lua-apps' fields", function()
		-- upvalues: CommonGameAnalyticsModule (upval), ExpectFunction (upval), eventNames (upval), GameDetailReferralTelemetryModule (upval), v1 (upval)
		CommonGameAnalyticsModule.reportOpenGameDetailWithId(1818, "sort-1", 55, 2, 4, 10, true, "ad-1", "900", "Home", "901", nil, nil, true, 1, 2, 3, nil, nil, "Sponsored", nil, { extra = "analytics", pg = "ignored" }, 0)
		ExpectFunction((eventNames())).toEqual({
			GameDetailReferralTelemetryModule.eventNames.gameDetailReferral
		})
		local Data = v1.recorded.telemetry[1].data
		ExpectFunction(Data.eventContext).toBe("home")
		ExpectFunction(Data.standardizedFields).toEqual({
			Enum.TelemetryStandardizedField.AddSessionInfo,
			Enum.TelemetryStandardizedField.AddOsInfo
		})
		ExpectFunction(Data.legacyOverrideTargetForEventIngest).toEqual(ExpectFunction.any("string"))
		ExpectFunction(Data.customFields).toEqual({
			pg = "home",
			tis = 10,
			sortPos = 2,
			pid = 1818,
			ad = "yes",
			isAd = "true",
			nativeAdData = "ad-1",
			universeId = "900",
			navigationUniverseId = "901",
			pos = 4,
			gameSetTypeId = "sort-1",
			gameSetTargetId = 55,
			topicDataPosition = 4,
			isSdui = "true",
			positionInRow = 1,
			rowNumber = 2,
			rowOnPage = 3,
			tileType = "Sponsored",
			seeAllFlag = 0,
			contentType = "Game",
			actionType = "OpenGameDetails",
			extra = "analytics",
			locale = ExpectFunction.any("string"),
			interactionUuid = ExpectFunction.any("string")
		})
		ExpectFunction(#v1.recorded.telemetry).toBe(1)
	end)
	ItFunction("SHOULD report GameDetailReferralInvalidInterface for fields the interface rejects", function()
		-- upvalues: TelemetrySinkCheckModule (upval), CommonGameAnalyticsModule (upval), v1 (upval), ExpectFunction (upval)
		TelemetrySinkCheckModule.allow("gameDetailReferral", "this test sends an invalid interface on purpose, to see it reported and still sent")
		TelemetrySinkCheckModule.markInput()
		CommonGameAnalyticsModule.reportOpenGameDetailFromGameDetail(1818, 3, 8, false, nil, true, "GameDetail", "42")
		local ErrorTypes = {}
		
		for _, value in v1.recorded.telemetry do
			if value.method == "LogCounter" then
				table.insert(ErrorTypes, value.data.customFields.errorType)
			end
		end
		ExpectFunction(ErrorTypes).toEqual({ "GameDetailReferralInvalidInterface" })
	end)
end)
DescribeFunction("reportOpenGameDetailFromGameDetail", function()
	-- upvalues: ItFunction (copy), CommonGameAnalyticsModule (copy), v1 (ref), ExpectFunction (copy)
	ItFunction("SHOULD send the recommended referral from a detail page", function()
		-- upvalues: CommonGameAnalyticsModule (upval), v1 (upval), ExpectFunction (upval)
		CommonGameAnalyticsModule.reportOpenGameDetailFromGameDetail(1818, 3, 8, false, nil, "900", "GameDetail", "42")
		local Data = v1.recorded.telemetry[1].data
		ExpectFunction(Data.eventContext).toBe("gameDetails")
		ExpectFunction(Data.customFields).toEqual({
			pg = "gameDetails",
			pos = 3,
			tis = 8,
			sortPos = 0,
			refId = "42",
			pid = 1818,
			ad = "no",
			nativeAdData = "",
			src = "recommended",
			universeId = "900",
			contentType = "Game",
			actionType = "OpenGameDetails",
			interactionUuid = ExpectFunction.any("string")
		})
	end)
end)
DescribeFunction("reportSeeAllWithId", function()
	-- upvalues: ItFunction (copy), CommonGameAnalyticsModule (copy), ExpectFunction (copy), v1 (ref), GamesPageInteractionTelemetryModule (copy), GetPlatformTargetModule (copy)
	ItFunction("SHOULD send gamesPageInteraction in the SeeAll context", function()
		-- upvalues: CommonGameAnalyticsModule (upval), ExpectFunction (upval), v1 (upval), GamesPageInteractionTelemetryModule (upval), GetPlatformTargetModule (upval)
		CommonGameAnalyticsModule.reportSeeAllWithId(12345, 77, "3")
		ExpectFunction(v1.recorded.telemetry[1].config.eventName).toBe(GamesPageInteractionTelemetryModule.eventNames.gamesPageInteraction)
		ExpectFunction(v1.recorded.telemetry[1].data).toEqual({
			eventContext = "SeeAll",
			standardizedFields = {
				Enum.TelemetryStandardizedField.AddSessionInfo,
				Enum.TelemetryStandardizedField.AddOsInfo
			},
			customFields = {
				aType = "touch",
				aValue = "12345",
				gameSetTargetId = 77,
				pos = 3
			},
			legacyOverrideTargetForEventIngest = GetPlatformTargetModule()
		})
	end)
end)
DescribeFunction("reportFilterChangeWithId", function()
	-- upvalues: ItFunction (copy), CommonGameAnalyticsModule (copy), ExpectFunction (copy), v1 (ref), GamesPageInteractionTelemetryModule (copy), GetPlatformTargetModule (copy)
	ItFunction("SHOULD send gamesPageInteraction in the SFMenu context", function()
		-- upvalues: CommonGameAnalyticsModule (upval), ExpectFunction (upval), v1 (upval), GamesPageInteractionTelemetryModule (upval), GetPlatformTargetModule (upval)
		CommonGameAnalyticsModule.reportFilterChangeWithId(7, "88", "2")
		ExpectFunction(v1.recorded.telemetry[1].config.eventName).toBe(GamesPageInteractionTelemetryModule.eventNames.gamesPageInteraction)
		ExpectFunction(v1.recorded.telemetry[1].data).toEqual({
			eventContext = "SFMenu",
			standardizedFields = {
				Enum.TelemetryStandardizedField.AddSessionInfo,
				Enum.TelemetryStandardizedField.AddOsInfo
			},
			customFields = {
				aType = "touch",
				aValue = "7",
				gameSetTargetId = "88",
				pos = 2
			},
			legacyOverrideTargetForEventIngest = GetPlatformTargetModule()
		})
	end)
end)
DescribeFunction("backToTopClickEvent", function()
	-- upvalues: ItFunction (copy), BackToTopAnalyticsModule (copy), ExpectFunction (copy), v1 (ref), BackToTopTelemetryModule (copy)
	ItFunction("SHOULD send backToTopClick with the page context and the standardized session fields", function()
		-- upvalues: BackToTopAnalyticsModule (upval), ExpectFunction (upval), v1 (upval), BackToTopTelemetryModule (upval)
		BackToTopAnalyticsModule.backToTopClickEvent("Home")
		ExpectFunction(v1.recorded.telemetry[1].config.eventName).toBe(BackToTopTelemetryModule.eventNames.backToTopClick)
		ExpectFunction(v1.recorded.telemetry[1].data).toEqual({
			eventContext = "Home",
			standardizedFields = {
				Enum.TelemetryStandardizedField.AddSessionInfo,
				Enum.TelemetryStandardizedField.AddOsInfo
			}
		})
	end)
end)
DescribeFunction("gameImpressionsEvent", function()
	-- upvalues: HostFlagsModule (copy), ItFunction (copy), GameImpressionsAnalyticsModule (copy), ExpectFunction (copy), eventNames (copy), v1 (ref)
	local function sentNames()
		-- upvalues: HostFlagsModule (upval)
		return if HostFlagsModule().FFlagLuaAppGameEventsTelemetryServiceShadowTraffic then { "gameImpressions", "gameImpressionsShadow" } else { "gameImpressions" }
	end
	
	local Tbl = {
		absPositions = "1,2",
		topicDataPositions = "1,2",
		rootPlaceIds = "11,12",
		universeIds = "21,22",
		gameSetTypeId = "sort-1",
		sortPos = 1,
		locale = "en-us",
		hasSponsoredContent = false
	}
	ItFunction("SHOULD send gameImpressions with the unified fields and analyticsData flattened", function()
		-- upvalues: Tbl (copy), GameImpressionsAnalyticsModule (upval), ExpectFunction (upval), eventNames (upval), sentNames (copy), v1 (upval)
		local Copy = table.clone(Tbl)
		Copy.analyticsData = { key_arr = "a,b", gameSetTypeId = "ignored" }
		GameImpressionsAnalyticsModule.gameImpressionsEvent("Home", Copy)
		ExpectFunction((eventNames())).toEqual((sentNames()))
		local Data = v1.recorded.telemetry[1].data
		ExpectFunction(Data.eventContext).toBe("Home")
		ExpectFunction(Data.standardizedFields).toEqual({
			Enum.TelemetryStandardizedField.AddSessionInfo,
			Enum.TelemetryStandardizedField.AddOsInfo
		})
		local Copy1 = table.clone(Tbl)
		Copy1.key_arr = "a,b"
		Copy1.contentType = "Game"
		Copy1.interactionUuid = ExpectFunction.any("string")
		ExpectFunction(Data.customFields).toEqual(Copy1)
		ExpectFunction(#v1.recorded.telemetry).toBe(#sentNames())
	end)
	ItFunction("SHOULD report GameImpressionsEventInvalidInterface and GameImpressionsEventMissingInterface", function()
		-- upvalues: Tbl (copy), GameImpressionsAnalyticsModule (upval), v1 (upval), ExpectFunction (upval)
		local Copy = table.clone(Tbl)
		Copy.sortPos = nil
		GameImpressionsAnalyticsModule.gameImpressionsEvent("Home", Copy)
		GameImpressionsAnalyticsModule.gameImpressionsEvent("Unknown", table.clone(Tbl))
		local ErrorTypes = {}
		
		for _, value in v1.recorded.telemetry do
			if value.method == "LogCounter" then
				table.insert(ErrorTypes, value.data.customFields.errorType)
			end
		end
		ExpectFunction(ErrorTypes).toEqual({
			"GameImpressionsEventInvalidInterface",
			"GameImpressionsEventMissingInterface"
		})
	end)
	ItFunction("SHOULD validate Campaign as Home and a Campaign see-all as the see-all interface", function()
		-- upvalues: Tbl (copy), GameImpressionsAnalyticsModule (upval), ExpectFunction (upval), v1 (upval), sentNames (copy)
		local Copy = table.clone(Tbl)
		Copy.seeAllFlag = 1
		GameImpressionsAnalyticsModule.gameImpressionsEvent("Campaign", table.clone(Tbl))
		ExpectFunction(#v1.recorded.telemetry).toBe(#sentNames())
		GameImpressionsAnalyticsModule.gameImpressionsEvent("Campaign", Copy)
		local ErrorTypes = {}
		
		for _, value in v1.recorded.telemetry do
			if value.method == "LogCounter" then
				table.insert(ErrorTypes, value.data.customFields.errorType)
			end
		end
		ExpectFunction(ErrorTypes).toEqual({ "GameImpressionsEventInvalidInterface" })
	end)
end)
DescribeFunction("reportGameImpressionCounts", function()
	-- upvalues: ItFunction (copy), GameImpressionCountsAnalyticsModule (copy), ExpectFunction (copy), v1 (ref)
	ItFunction("SHOULD count a Campaign batch as `Campaign`, and a Campaign see-all as `GamesList`", function()
		-- upvalues: GameImpressionCountsAnalyticsModule (upval), ExpectFunction (upval), v1 (upval)
		GameImpressionCountsAnalyticsModule.reportGameImpressionCounts("Campaign", 1)
		GameImpressionCountsAnalyticsModule.reportGameImpressionCounts("Campaign", 1, 1)
		ExpectFunction(v1.recorded.telemetry[1].config.eventName).toMatch("%-GameImps%-Campaign$")
		ExpectFunction(v1.recorded.telemetry[2].config.eventName).toMatch("%-GameImps%-GamesList$")
	end)
	ItFunction("SHOULD count `<Platform>-GameImps-<Context>` by the impressions sent", function()
		-- upvalues: GameImpressionCountsAnalyticsModule (upval), v1 (upval), ExpectFunction (upval)
		GameImpressionCountsAnalyticsModule.reportGameImpressionCounts("Games", 3, 1)
		GameImpressionCountsAnalyticsModule.reportGameImpressionCounts("recommended", 2)
		local TelemetryEntry = v1.recorded.telemetry[1]
		local TelemetryEntry1 = v1.recorded.telemetry[2]
		ExpectFunction(TelemetryEntry.method).toBe("LogCounter")
		ExpectFunction(TelemetryEntry.config.eventName).toMatch("^%a+%-GameImps%-GamesList$")
		ExpectFunction(TelemetryEntry.value).toBe(3)
		ExpectFunction(TelemetryEntry1.config.eventName).toMatch("%-GameImps%-GameDetail$")
		ExpectFunction(TelemetryEntry1.value).toBe(2)
	end)
	ItFunction("SHOULD send every counter, as lua-apps' unsampled reportCounterSimple did", function()
		-- upvalues: GameImpressionCountsAnalyticsModule (upval), ExpectFunction (upval), v1 (upval)
		GameImpressionCountsAnalyticsModule.reportGameImpressionCounts("Games", 3)
		ExpectFunction(v1.recorded.telemetry[1].config.throttlingPercentage).toBe(10000)
	end)
end)
DescribeFunction("feed item row data counters", function()
	-- upvalues: ItFunction (copy), FeedItemRowDataAnalyticsModule (copy), ExpectFunction (copy), v1 (ref), FeedItemRowDataTelemetryModule (copy)
	ItFunction("SHOULD count the hit and the miss as one telemetry counter each", function()
		-- upvalues: FeedItemRowDataAnalyticsModule (upval), ExpectFunction (upval), v1 (upval), FeedItemRowDataTelemetryModule (upval)
		FeedItemRowDataAnalyticsModule.logFeedItemRowDataHit()
		FeedItemRowDataAnalyticsModule.logFeedItemRowDataMissing()
		ExpectFunction(#v1.recorded.telemetry).toBe(2)
		ExpectFunction(v1.recorded.telemetry[1].method).toBe("LogCounter")
		ExpectFunction(v1.recorded.telemetry[1].config.eventName).toBe(FeedItemRowDataTelemetryModule.eventNames.feedItemRowDataHitCounter)
		ExpectFunction(v1.recorded.telemetry[2].config.eventName).toBe(FeedItemRowDataTelemetryModule.eventNames.feedItemRowDataMissingCounter)
	end)
end)
DescribeFunction("impressionSenders on SearchLandingPage", function()
	-- upvalues: DiscoveryAnalytics (copy), ItFunction (copy), v1 (ref), ExpectFunction (copy)
	local ImpressionSendersModule = require(DiscoveryAnalytics.impressionSenders)
	
	local function _(p1: number)
		return {
			isBlank = false,
			isSponsored = false,
			sponsoredGamePreviewVideoEligible = false,
			tileType = "GameTile",
			adId = 0,
			thumbnailAssetId = "0",
			thumbnailListId = "0",
			videoAssetId = "0",
			videoIsMoment = false,
			footerTextLiteral = "",
			footerLocalizationKey = "",
			placeId = p1 + 100,
			universeId = p1 + 200
		}
	end
	
	ItFunction("SHOULD send lua-apps' fields, rows included, with no interface error", function()
		-- upvalues: ImpressionSendersModule (copy), v1 (upval), ExpectFunction (upval)
		ImpressionSendersModule.sendFromTopicContents({ 1, 2 }, {
			{
				isBlank = false,
				isSponsored = false,
				sponsoredGamePreviewVideoEligible = false,
				tileType = "GameTile",
				placeId = 101,
				universeId = 201,
				adId = 0,
				thumbnailAssetId = "0",
				thumbnailListId = "0",
				videoAssetId = "0",
				videoIsMoment = false,
				footerTextLiteral = "",
				footerLocalizationKey = ""
			},
			{
				isBlank = false,
				isSponsored = false,
				sponsoredGamePreviewVideoEligible = false,
				tileType = "GameTile",
				placeId = 102,
				universeId = 202,
				adId = 0,
				thumbnailAssetId = "0",
				thumbnailListId = "0",
				videoAssetId = "0",
				videoIsMoment = false,
				footerTextLiteral = "",
				footerLocalizationKey = ""
			}
		}, {
			eventContext = "SearchLandingPage",
			gameSortId = "sort-1",
			sortPos = 1,
			startRow = 2,
			itemsPerRow = 6
		})
		local ErrorTypes = {}
		local v2 = nil
		
		for _, value in v1.recorded.telemetry do
			local CustomFields = if value.data then value.data.customFields else nil
			
			if value.method == "LogCounter" and CustomFields ~= nil and CustomFields.errorType ~= nil then
				table.insert(ErrorTypes, CustomFields.errorType)
			elseif value.method == "LogEvent" and v2 == nil then
				v2 = value.data
			end
		end
		ExpectFunction(ErrorTypes).toEqual({})
		ExpectFunction(v2.customFields.rows).toBe("1,1")
		ExpectFunction(v2.customFields.rowsOnPage).toBe("2,2")
		ExpectFunction(v2.customFields.positionsInRows).toBe("1,2")
	end)
end)