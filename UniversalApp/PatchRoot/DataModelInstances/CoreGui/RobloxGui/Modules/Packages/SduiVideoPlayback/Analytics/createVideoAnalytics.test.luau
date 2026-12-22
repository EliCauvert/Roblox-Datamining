local SduiVideoPlayback = script:FindFirstAncestor("SduiVideoPlayback")
local Parent = SduiVideoPlayback.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TelemetrySinkCheckModule = require(Parent.Dev.HostDev.telemetrySinkCheck)
local VideoPlaybackTelemetryModule = require(SduiVideoPlayback.Generated.VideoPlaybackTelemetry)
local CreateVideoAnalyticsModule = require(script.Parent.createVideoAnalytics)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function declaredEventNames()
	-- upvalues: VideoPlaybackTelemetryModule (copy)
	return {
		[VideoPlaybackTelemetryModule.discoveryVideoPlayConfig().eventName] = true,
		[VideoPlaybackTelemetryModule.discoveryVideoEndConfig().eventName] = true,
		[VideoPlaybackTelemetryModule.discoveryVideoLoopConfig().eventName] = true,
		[VideoPlaybackTelemetryModule.discoveryVideoLoadEventConfig().eventName] = true,
		[VideoPlaybackTelemetryModule.videoEngagementEventConfig().eventName] = true
	}
end

local function videoEvents(p1)
	-- upvalues: declaredEventNames (copy)
	local EventNames = {}
	local DeclaredEventNamesResult = declaredEventNames()
	
	for _, value in p1.recorded.telemetry do
		if DeclaredEventNamesResult[value.config.eventName] then
			table.insert(EventNames, value.config.eventName)
		end
	end
	return EventNames
end

local config = {
	videoAssetId = "asset-1",
	isMoment = true,
	universeId = "11",
	rootPlaceId = "22",
	nativeAdData = nil,
	tileType = "GameTile",
	contentType = "Game",
	clickoutUrl = nil
}
local config1 = {
	videoAssetId = "asset-2",
	isMoment = false,
	universeId = nil,
	rootPlaceId = nil,
	nativeAdData = "ad-9",
	tileType = "OneByTwoTile",
	contentType = "AdLink",
	clickoutUrl = "https://example.com/out"
}

local function _(p2)
	-- upvalues: CreateVideoAnalyticsModule (copy)
	return CreateVideoAnalyticsModule({
		pageContext = "Home",
		gameSetTypeId = "sort-5",
		sortPos = 3,
		entryAt = function(p3)
			-- upvalues: p2 (copy)
			return if p3 == nil then nil else p2[p3]
		end
	})
end

ItFunction("sends the play event with the tile's fields and the page as context", function()
	-- upvalues: Callback (copy), config (copy), CreateVideoAnalyticsModule (copy), ExpectFunction (copy), VideoPlaybackTelemetryModule (copy)
	local CallbackResult = Callback()
	local list = { config }
	CreateVideoAnalyticsModule({
		pageContext = "Home",
		gameSetTypeId = "sort-5",
		sortPos = 3,
		entryAt = function(p2)
			-- upvalues: list (copy)
			return if p2 == nil then nil else list[p2]
		end
	}).reportVideoPlay(1, "session-1")
	local TelemetryEntry = CallbackResult.recorded.telemetry[1]
	ExpectFunction(TelemetryEntry.config.eventName).toBe(VideoPlaybackTelemetryModule.discoveryVideoPlayConfig().eventName)
	ExpectFunction(TelemetryEntry.data.eventContext).toBe("Home")
	ExpectFunction(TelemetryEntry.data.customFields).toEqual({
		videoAssetId = "asset-1",
		videoPlaybackSessionId = "session-1",
		universeId = "11",
		rootPlaceId = "22",
		gameSetTypeId = "sort-5",
		sortPos = 3,
		tileType = "GameTile",
		contentType = "Game",
		isMoment = true
	})
end)
ItFunction("sends the end event with the reason, the playback time and the target experience", function()
	-- upvalues: Callback (copy), config (copy), CreateVideoAnalyticsModule (copy), ExpectFunction (copy), VideoPlaybackTelemetryModule (copy)
	local CallbackResult = Callback()
	local list = { config }
	CreateVideoAnalyticsModule({
		pageContext = "Home",
		gameSetTypeId = "sort-5",
		sortPos = 3,
		entryAt = function(p2)
			-- upvalues: list (copy)
			return if p2 == nil then nil else list[p2]
		end
	}).reportVideoEnd(1, "tileClicked", nil, 4.5, "33")
	local TelemetryEntry = CallbackResult.recorded.telemetry[1]
	ExpectFunction(TelemetryEntry.config.eventName).toBe(VideoPlaybackTelemetryModule.discoveryVideoEndConfig().eventName)
	ExpectFunction(TelemetryEntry.data.customFields.videoPlaybackSessionId).toBe("INVALID_SESSION_ID")
	ExpectFunction(TelemetryEntry.data.customFields.endReason).toBe("tileClicked")
	ExpectFunction(TelemetryEntry.data.customFields.playbackTime).toBe(4.5)
	ExpectFunction(TelemetryEntry.data.customFields.targetUniverseId).toBe("33")
end)
ItFunction("sends the loop event", function()
	-- upvalues: Callback (copy), config (copy), CreateVideoAnalyticsModule (copy), ExpectFunction (copy), VideoPlaybackTelemetryModule (copy)
	local CallbackResult = Callback()
	local list = { config }
	CreateVideoAnalyticsModule({
		pageContext = "Home",
		gameSetTypeId = "sort-5",
		sortPos = 3,
		entryAt = function(p2)
			-- upvalues: list (copy)
			return if p2 == nil then nil else list[p2]
		end
	}).reportVideoLoop(1, "session-1")
	ExpectFunction(CallbackResult.recorded.telemetry[1].config.eventName).toBe(VideoPlaybackTelemetryModule.discoveryVideoLoopConfig().eventName)
	ExpectFunction(CallbackResult.recorded.telemetry[1].data.customFields.videoPlaybackSessionId).toBe("session-1")
end)
ItFunction("sends the load event, then the load engagement action with the universe as the source", function()
	-- upvalues: Callback (copy), TelemetrySinkCheckModule (copy), config (copy), CreateVideoAnalyticsModule (copy), ExpectFunction (copy), VideoPlaybackTelemetryModule (copy)
	local CallbackResult = Callback()
	TelemetrySinkCheckModule.markInput()
	local list = { config }
	CreateVideoAnalyticsModule({
		pageContext = "Home",
		gameSetTypeId = "sort-5",
		sortPos = 3,
		entryAt = function(p2)
			-- upvalues: list (copy)
			return if p2 == nil then nil else list[p2]
		end
	}).reportVideoLoad(1, "session-1", 12, 0.4)
	ExpectFunction(CallbackResult.recorded.telemetry[1].config.eventName).toBe(VideoPlaybackTelemetryModule.discoveryVideoLoadEventConfig().eventName)
	ExpectFunction(CallbackResult.recorded.telemetry[1].data.customFields.totalDuration).toBe(12)
	ExpectFunction(CallbackResult.recorded.telemetry[1].data.customFields.loadTime).toBe(0.4)
	ExpectFunction(CallbackResult.recorded.telemetry[2].config.eventName).toBe(VideoPlaybackTelemetryModule.videoEngagementEventConfig().eventName)
	ExpectFunction(CallbackResult.recorded.telemetry[2].data.eventContext).toBe("Home")
	ExpectFunction(CallbackResult.recorded.telemetry[2].data.customFields).toEqual({
		videoAssetId = "asset-1",
		source = "universe",
		sourceId = "11",
		playbackSessionId = "session-1",
		loadTime = 0.4,
		videoEngagementEventType = "VIDEO_ACTION",
		actionType = "load"
	})
end)
ItFunction("reports an ad link's clickout URL as the engagement source id and needs no universe", function()
	-- upvalues: Callback (copy), TelemetrySinkCheckModule (copy), config1 (copy), CreateVideoAnalyticsModule (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	TelemetrySinkCheckModule.markInput()
	local list = { config1 }
	CreateVideoAnalyticsModule({
		pageContext = "Home",
		gameSetTypeId = "sort-5",
		sortPos = 3,
		entryAt = function(p2)
			-- upvalues: list (copy)
			return if p2 == nil then nil else list[p2]
		end
	}).reportVideoLoad(1, "session-2", 8, 0.2)
	ExpectFunction(CallbackResult.recorded.telemetry[1].data.customFields.nativeAdData).toBe("ad-9")
	ExpectFunction(CallbackResult.recorded.telemetry[2].data.customFields.source).toBe("adLink")
	ExpectFunction(CallbackResult.recorded.telemetry[2].data.customFields.sourceId).toBe("https://example.com/out")
end)
ItFunction("reports an index with no item and sends nothing", function()
	-- upvalues: Callback (copy), CreateVideoAnalyticsModule (copy), ExpectFunction (copy), videoEvents (copy)
	local CallbackResult = Callback()
	local t = {}
	CreateVideoAnalyticsModule({
		pageContext = "Home",
		gameSetTypeId = "sort-5",
		sortPos = 3,
		entryAt = function(p2)
			-- upvalues: t (copy)
			return if p2 == nil then nil else t[p2]
		end
	}).reportVideoPlay(2, "session-1")
	local t1 = {}
	CreateVideoAnalyticsModule({
		pageContext = "Home",
		gameSetTypeId = "sort-5",
		sortPos = 3,
		entryAt = function(p2)
			-- upvalues: t1 (copy)
			return if p2 == nil then nil else t1[p2]
		end
	}).reportVideoPlay(nil, "session-1")
	ExpectFunction(#videoEvents(CallbackResult)).toBe(0)
	ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(1)
end)
ItFunction("sends a tile's events with no index when the tile's own item is the only one it can mean", function()
	-- upvalues: Callback (copy), CreateVideoAnalyticsModule (copy), config (copy), ExpectFunction (copy), videoEvents (copy), VideoPlaybackTelemetryModule (copy)
	local CallbackResult = Callback()
	local VideoAnalyticsModule = CreateVideoAnalyticsModule({
		pageContext = "Home",
		gameSetTypeId = "sort-5",
		sortPos = 3,
		isIndexIgnored = true,
		entryAt = function()
			-- upvalues: config (upval)
			return config
		end
	})
	VideoAnalyticsModule.reportVideoEnd(nil, "playabilityCheckFailed", nil, -1, nil)
	VideoAnalyticsModule.reportVideoLoop(nil, "session-1")
	ExpectFunction((videoEvents(CallbackResult))).toEqual({
		VideoPlaybackTelemetryModule.discoveryVideoEndConfig().eventName,
		VideoPlaybackTelemetryModule.discoveryVideoLoopConfig().eventName
	})
end)
ItFunction("reports an item with no video asset and sends nothing", function()
	-- upvalues: Callback (copy), CreateVideoAnalyticsModule (copy), ExpectFunction (copy), videoEvents (copy)
	local CallbackResult = Callback()
	local list = {
		{
			videoAssetId = nil,
			isMoment = false,
			universeId = "11",
			rootPlaceId = nil,
			nativeAdData = nil,
			tileType = nil,
			contentType = nil,
			clickoutUrl = nil
		}
	}
	CreateVideoAnalyticsModule({
		pageContext = "Home",
		gameSetTypeId = "sort-5",
		sortPos = 3,
		entryAt = function(p2)
			-- upvalues: list (copy)
			return if p2 == nil then nil else list[p2]
		end
	}).reportVideoEnd(1, "scrollStart", "session-1", 1, nil)
	ExpectFunction(#videoEvents(CallbackResult)).toBe(0)
	ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(1)
end)
ItFunction("reports a load for an item with neither a universe nor an ad link, and still sends the load event", function()
	-- upvalues: Callback (copy), TelemetrySinkCheckModule (copy), CreateVideoAnalyticsModule (copy), ExpectFunction (copy), videoEvents (copy), VideoPlaybackTelemetryModule (copy)
	local CallbackResult = Callback()
	TelemetrySinkCheckModule.markInput()
	local list = {
		{
			videoAssetId = "asset-3",
			isMoment = false,
			universeId = nil,
			rootPlaceId = nil,
			nativeAdData = nil,
			tileType = nil,
			contentType = "Game",
			clickoutUrl = nil
		}
	}
	CreateVideoAnalyticsModule({
		pageContext = "Home",
		gameSetTypeId = "sort-5",
		sortPos = 3,
		entryAt = function(p2)
			-- upvalues: list (copy)
			return if p2 == nil then nil else list[p2]
		end
	}).reportVideoLoad(1, "session-1", 5, 0.1)
	ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(1)
	ExpectFunction((videoEvents(CallbackResult))).toEqual({
		VideoPlaybackTelemetryModule.discoveryVideoLoadEventConfig().eventName
	})
end)
ItFunction("sends the collection an entry names, as it is at each report, over the sender's own", function()
	-- upvalues: Callback (copy), config (copy), CreateVideoAnalyticsModule (copy), TelemetrySinkCheckModule (copy), declaredEventNames (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	
	local function inCollection(GameSetTypeId, SortPos)
		-- upvalues: config (upval)
		return {
			videoAssetId = config.videoAssetId,
			isMoment = config.isMoment,
			universeId = config.universeId,
			rootPlaceId = config.rootPlaceId,
			nativeAdData = config.nativeAdData,
			tileType = config.tileType,
			contentType = config.contentType,
			clickoutUrl = config.clickoutUrl,
			gameSetTypeId = GameSetTypeId,
			sortPos = SortPos
		}
	end
	
	local SortA = inCollection("sort-A", 1)
	local VideoAnalyticsModule = CreateVideoAnalyticsModule({
		pageContext = "Home",
		gameSetTypeId = "sort-5",
		sortPos = 3,
		entryAt = function()
			-- upvalues: SortA (ref)
			return SortA
		end
	})
	local ReportVideoLoopFunction: (any, any) -> () = VideoAnalyticsModule.reportVideoLoop
	VideoAnalyticsModule.reportVideoPlay(1, "s")
	SortA = inCollection("sort-B", 2)
	ReportVideoLoopFunction(1, "s")
	TelemetrySinkCheckModule.markInput()
	VideoAnalyticsModule.reportVideoLoad(1, "s", 12, 0.4)
	VideoAnalyticsModule.reportVideoEnd(1, "completed", "s", 4, nil)
	local List = {}
	local DeclaredEventNamesResult = declaredEventNames()
	
	for _, value in CallbackResult.recorded.telemetry do
		if DeclaredEventNamesResult[value.config.eventName] and value.data.customFields.gameSetTypeId ~= nil then
			table.insert(List, {
				gameSetTypeId = value.data.customFields.gameSetTypeId,
				sortPos = value.data.customFields.sortPos
			})
		end
	end
	ExpectFunction(List[1]).toEqual({ gameSetTypeId = "sort-A", sortPos = 1 })
	ExpectFunction(#List).toBeGreaterThanOrEqual(4)
	
	for i = 2, #List do
		ExpectFunction(List[i]).toEqual({ gameSetTypeId = "sort-B", sortPos = 2 })
	end
end)