-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.0ms ]]

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local CryoModule = require(Parent.Cryo)
local LoggingProtocolModule = require(Parent.LoggingProtocol)
local TutilsModule = require(Parent.tutils)
local _ = require(SduiCoreSystem.SduiBuilderTypes)
local _ = require(SduiCoreSystem.SduiComponentType)
local _ = require(SduiCoreSystem.SduiErrors)
local FFlagLuaAppAddHasOneByTwoField = require(Parent.SharedFlags).FFlagLuaAppAddHasOneByTwoField
local FFlagLuaAppAddHasOneByTwoFieldSdui = require(Parent.SharedFlags).FFlagLuaAppAddHasOneByTwoFieldSdui
local FFlagLuaAppSduiHomeFeedStats = require(Parent.SharedFlags).FFlagLuaAppSduiHomeFeedStats
local Data = {
	eventName = "DiscoverySdui_ErrorDetails",
	description = "Error details related to discovery server-driven ui",
	links = "",
	backends = {
		LoggingProtocolModule.TelemetryBackends.Points,
		LoggingProtocolModule.TelemetryBackends.EventIngest
	},
	throttlingPercentage = game:DefineFastInt("DiscoverySduiErrorHundredthsPercent", 0),
	lastUpdated = { 24, 11, 4 }
}
local Data1 = {
	eventName = "DiscoverySdui_ErrorCounter",
	throttlingPercentage = 0,
	description = "Error related to discovery server-driven ui",
	backends = { LoggingProtocolModule.TelemetryBackends.Counter },
	lastUpdated = { 24, 12, 14 }
}
local Data2 = {
	eventName = "DiscoverySdui_Timers",
	description = "Timers related to discovery server-driven ui",
	links = "",
	backends = {
		LoggingProtocolModule.TelemetryBackends.Points,
		LoggingProtocolModule.TelemetryBackends.EventIngest
	},
	throttlingPercentage = game:DefineFastInt("DiscoverySduiTimerEventsHundredthsPercent", 0),
	lastUpdated = { 25, 3, 14 }
}
local Data3 = {
	eventName = "DiscoverySdui_FeedStats",
	description = "Stats for feed response. Number of items per collection",
	links = "",
	backends = {
		LoggingProtocolModule.TelemetryBackends.Points,
		LoggingProtocolModule.TelemetryBackends.EventIngest
	},
	throttlingPercentage = game:DefineFastInt("DiscoveryFeedStatsHundredthsPercent", 0),
	lastUpdated = { 25, 5, 27 }
}

local function makeErrorKey(ErrorType, p1): string --[[ Line: 71 | Recovered 1 call inlined by the compiler ]]
	return `{ErrorType}_{p1.name}_{p1.componentType}_{p1.parserName}_{p1.propName}`
end

local T = {}

return {
	clearSeenErrors = function()
		-- upvalues: T (ref)
		T = {}
	end,
	reportError = function(ErrorType, p1, Page, p2)
		-- upvalues: LoggingProtocolModule (copy), T (ref), Data1 (copy), Data (copy), CryoModule (copy), TutilsModule (copy), makeErrorKey (copy)
		local p3 = p2 or LoggingProtocolModule.default
		assert(p3, "loggingProtocol must exist")
		local ErrorKey: string = makeErrorKey(ErrorType, p1)
		
		if T[ErrorKey] then return end
		T[ErrorKey] = true
		p3:logRobloxTelemetryCounter(Data1, 1, {
			errorType = ErrorType,
			name = if p1 then p1.name else nil,
			componentType = if p1 then p1.componentType else nil,
			propName = if p1 then p1.propName else nil,
			parserName = if p1 then p1.parserName else nil,
			page = Page
		})
		p3:logRobloxTelemetryEvent(Data, {
			Enum.TelemetryStandardizedField.AddSessionInfo,
			Enum.TelemetryStandardizedField.AddOsInfo
		}, CryoModule.Dictionary.union({ errorType = ErrorType, page = Page }, p1 or {}), Page)
		
		if not _G.__TESTEZ_RUNNING_TEST__ then
			warn(`Discovery server-driven ui error \n{ErrorType} \n{TutilsModule.toString(p1)}`)
		end
	end,
	reportCounter = function(p1, p2, p3, p4)
		-- upvalues: LoggingProtocolModule (copy), TutilsModule (copy)
		local p5 = p4 or LoggingProtocolModule.default
		assert(p5, "loggingProtocol must exist")
		p5:logRobloxTelemetryCounter({
			throttlingPercentage = 0,
			description = "Counters related to discovery server-driven ui",
			eventName = `DiscoverySdui_Counter_{p1}`,
			backends = { LoggingProtocolModule.TelemetryBackends.Counter },
			lastUpdated = { 25, 2, 5 }
		}, 1, if p2 then {
			name = if p2 then p2.name else nil,
			componentType = if p2 then p2.componentType else nil,
			propName = if p2 then p2.propName else nil,
			parserName = if p2 then p2.parserName else nil
		} else nil)
		
		if not p3 and not _G.__TESTEZ_RUNNING_TEST__ and not _G.__TEST_SUITE_PACKAGE__ then
			warn(`Discovery server-driven ui counter \n{p1} \n{TutilsModule.toString(p2)}`)
		end
	end,
	reportTimers = function(List, p1, p2)
		-- upvalues: LoggingProtocolModule (copy), Data2 (copy)
		local p3 = p2 or LoggingProtocolModule.default
		assert(p3, "loggingProtocol must exist")
		
		for Flow, Value in List do
			p3:logRobloxTelemetryEvent(Data2, {
				Enum.TelemetryStandardizedField.AddSessionInfo,
				Enum.TelemetryStandardizedField.AddOsInfo
			}, {
				flow = Flow,
				durationMs = Value.durationMs,
				count = Value.count,
				failed = Value.failed
			}, p1)
		end
	end,
	reportOmniFeedStats = function(List, p4, AppPage, SduiResponseRequestId, p5, HasOneByTwo)
		-- upvalues: LoggingProtocolModule (copy), FFlagLuaAppAddHasOneByTwoField (copy), Data3 (copy)
		local p6 = p5 or LoggingProtocolModule.default
		assert(p6, "loggingProtocol must exist")
		
		if not List then return end
		local p7 = p4 or {}
		local T = {}
		local T1 = {}
		local Items = nil
		local Count = nil
		
		for _, Value in List do
			if Value.topicId then
				local IsSdui = Value.treatmentType == "sdui"
				T1[Value.topicId] = IsSdui
				
				if IsSdui then
					Count = 0
					local FeedItems = p7.feed and (p7.feed.props and p7.feed.props.feedItems)
					
					if FeedItems then
						for _, FeedItem in FeedItems do
							if FeedItem.feedItemKey == Value.feedItemKey then
								Items = FeedItem.props and FeedItem.props.items
								
								if Items then
									Count = #Items
									break
								else
									if not FeedItem.props or not FeedItem.props.item then break end
									Count = 1
									break
								end
							end
						end
					end
					T[Value.topicId] = (T[Value.topicId] or 0) + Count
				else
					T[Value.topicId] = (T[Value.topicId] or 0) + (Value.recommendationList and #Value.recommendationList or 0)
				end
			end
		end
		local T2 = {}
		
		for i, Value in T do
			T2[`{i}_item_count`] = Value
			T2[`{i}_is_sdui`] = if T1[i] then 1 else 0
		end
		T2.appPage = AppPage
		T2.sduiResponseRequestId = SduiResponseRequestId
		
		if FFlagLuaAppAddHasOneByTwoField then
			T2.hasOneByTwo = HasOneByTwo
		end
		p6:logRobloxTelemetryEvent(Data3, {
			Enum.TelemetryStandardizedField.AddSessionInfo,
			Enum.TelemetryStandardizedField.AddOsInfo
		}, T2, AppPage)
	end,
	reportSduiV2FeedStats = if FFlagLuaAppSduiHomeFeedStats then function(List, AppPage, SduiResponseRequestId, p8, HasOneByTwo)
		-- upvalues: LoggingProtocolModule (copy), FFlagLuaAppAddHasOneByTwoFieldSdui (copy), Data3 (copy)
		local p9 = p8 or LoggingProtocolModule.default
		assert(p9, "loggingProtocol must exist")
		
		if next(List) == nil then return end
		local ItemCounts = {}
		
		for i, Value in List do
			if Value.itemCount ~= nil then
				ItemCounts[`{i}_item_count`] = Value.itemCount
			end
			ItemCounts[`{i}_is_sdui`] = 1
			ItemCounts[`{i}_position`] = Value.position
		end
		ItemCounts.appPage = AppPage
		ItemCounts.sduiResponseRequestId = SduiResponseRequestId
		ItemCounts.feedSource = "SduiV2FullPage"
		
		if FFlagLuaAppAddHasOneByTwoFieldSdui then
			ItemCounts.hasOneByTwo = HasOneByTwo
		end
		p9:logRobloxTelemetryEvent(Data3, {
			Enum.TelemetryStandardizedField.AddSessionInfo,
			LoggingProtocolModule.StandardizedFields.addOsInfo
		}, ItemCounts, AppPage)
	end else nil
}