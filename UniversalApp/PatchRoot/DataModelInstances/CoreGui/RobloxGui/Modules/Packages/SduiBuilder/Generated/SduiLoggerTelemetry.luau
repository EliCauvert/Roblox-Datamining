local Parent = script:FindFirstAncestor("SduiBuilder").Parent

local function discoverySduiCounterConfig(EventName)
	return {
		throttlingPercentage = 0,
		description = "Counters related to discovery server-driven ui",
		eventName = EventName,
		backends = table.freeze({ "RobloxTelemetryCounter" }),
		lastUpdated = table.freeze({ 25, 2, 5 })
	}
end

local config = {
	eventName = "DiscoverySdui_ErrorCounter",
	throttlingPercentage = 0,
	description = "Error related to discovery server-driven ui",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 24, 12, 14 })
}
local Tbl = {
	eventName = "DiscoverySdui_ErrorDetails",
	description = "Error details related to discovery server-driven ui",
	links = "",
	backends = table.freeze({ "Points", "EventIngest" }),
	lastUpdated = table.freeze({ 24, 11, 4 })
}
local Tbl1 = {
	eventName = "DiscoverySdui_FeedStats",
	description = "Stats for feed response. Number of items per collection",
	links = "",
	backends = table.freeze({ "Points", "EventIngest" }),
	lastUpdated = table.freeze({ 25, 5, 27 })
}
local Frozen = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})
local Frozen1 = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})

return table.freeze({
	discoverySduiCounterConfig = discoverySduiCounterConfig,
	sendDiscoverySdui_Counter = function(EventName, CustomFields)
		-- upvalues: Parent (copy), discoverySduiCounterConfig (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(discoverySduiCounterConfig(EventName), if CustomFields then { customFields = CustomFields } else nil, 1)
	end,
	sendDiscoverySdui_ErrorCounter = function(CustomFields)
		-- upvalues: Parent (copy), config (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config, { customFields = CustomFields }, 1)
	end,
	discoverySduiErrorDetailsConfig = function()
		-- upvalues: Tbl (copy), Parent (copy)
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntDiscoverySduiErrorHundredthsPercent
		
		return Copy
	end,
	sendDiscoverySdui_ErrorDetails = function(EventContext, CustomFields, p1)
		-- upvalues: Parent (copy), Tbl (copy), Frozen (copy)
		local CustomFields1 = CustomFields
		
		if p1 ~= nil then
			local t = {}
			
			for _, value in { p1, CustomFields } do
				for i, value1 in value do
					t[i] = value1
				end
			end
			CustomFields1 = t
		end
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntDiscoverySduiErrorHundredthsPercent
		LogEventFunction(Copy, {
			eventContext = EventContext,
			standardizedFields = Frozen,
			customFields = CustomFields1
		})
	end,
	discoverySduiFeedStatsConfig = function()
		-- upvalues: Tbl1 (copy), Parent (copy)
		local Copy = table.clone(Tbl1)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntDiscoveryFeedStatsHundredthsPercent
		
		return Copy
	end,
	sendDiscoverySdui_FeedStats = function(EventContext, CustomFields, p2)
		-- upvalues: Parent (copy), Tbl1 (copy), Frozen1 (copy)
		local CustomFields1 = CustomFields
		
		if p2 ~= nil then
			local t = {}
			
			for _, value in { p2, CustomFields } do
				for i, value1 in value do
					t[i] = value1
				end
			end
			CustomFields1 = t
		end
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl1)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntDiscoveryFeedStatsHundredthsPercent
		LogEventFunction(Copy, {
			eventContext = EventContext,
			standardizedFields = Frozen1,
			customFields = CustomFields1
		})
	end,
	eventNames = table.freeze({
		DiscoverySdui_ErrorCounter = "DiscoverySdui_ErrorCounter",
		DiscoverySdui_ErrorDetails = "DiscoverySdui_ErrorDetails",
		DiscoverySdui_FeedStats = "DiscoverySdui_FeedStats"
	})
})