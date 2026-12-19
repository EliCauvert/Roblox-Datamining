local Parent = script:FindFirstAncestor("IntervalPerformanceTracker").Parent

local function intervalFpsstatConfig(EventName)
	return {
		description = "Stat to track FPS metrics.",
		links = "",
		eventName = EventName,
		backends = table.freeze({ "RobloxTelemetryStat" }),
		lastUpdated = table.freeze({ 2025, 4, 28 })
	}
end

local Tbl = {
	eventName = "luaIntervalPerformanceTrackerTelemetry",
	description = "Report lua performance tracking metrics to Grafana.",
	links = "https://roblox.atlassian.net/wiki/spaces/USER/pages/2379481365/Parallelize+work+through+the+new+multi-threading+API",
	backends = table.freeze({ "Points" }),
	lastUpdated = table.freeze({ 24, 1, 10 })
}
local config = {
	eventName = "luaScrollFrameBucket",
	description = "Per-frame-time-band frame counts for scroll perf; one increment per band per scroll session.",
	links = "",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 2026, 9, 1 })
}
local config1 = {
	eventName = "luaScrollSession",
	description = "Completed scroll-session count for scroll perf; one increment per session. Carries a jank_band label (per-session % of frames >= 18 ms, bucketed) so sum by jank_band is the session count and the per-band split reproduces the rollup's sessions_jank_* histogram.",
	links = "",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 2026, 9, 1 })
}
local config2 = {
	eventName = "robloxFPSMetrics",
	throttlingPercentage = 10000,
	description = "An interval's FPS metrics (the AverageFPS stat payload), keyed by the interval name as the context.",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 11, 13 })
}
local Frozen = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})

return table.freeze({
	intervalFpsstatConfig = intervalFpsstatConfig,
	sendIntervalFPSStat = function(EventName, p1, CustomFields)
		-- upvalues: Parent (copy), intervalFpsstatConfig (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logStat(intervalFpsstatConfig(EventName), { customFields = CustomFields }, p1)
	end,
	luaIntervalPerformanceTrackerTelemetryConfig = function()
		-- upvalues: Parent (copy), Tbl (copy)
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntIntervalPerformanceTrackerEventThrottleHundrethsPercent
		
		return Copy
	end,
	sendLuaIntervalPerformanceTrackerTelemetry = function(CustomFields, p1)
		-- upvalues: Parent (copy), Tbl (copy)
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
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntIntervalPerformanceTrackerEventThrottleHundrethsPercent
		LogEventFunction(Copy, { customFields = CustomFields1 })
	end,
	sendLuaScrollFrameBucket = function(CustomFields, p2, p3)
		-- upvalues: Parent (copy), config (copy)
		local CustomFields1 = CustomFields
		
		if p3 ~= nil then
			local t = {}
			
			for _, value in { p3, CustomFields } do
				for i, value1 in value do
					t[i] = value1
				end
			end
			CustomFields1 = t
		end
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config, { customFields = CustomFields1 }, p2)
	end,
	sendLuaScrollSession = function(CustomFields, p4)
		-- upvalues: Parent (copy), config1 (copy)
		local CustomFields1 = CustomFields
		
		if p4 ~= nil then
			local t = {}
			
			for _, value in { p4, CustomFields } do
				for i, value1 in value do
					t[i] = value1
				end
			end
			CustomFields1 = t
		end
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config1, { customFields = CustomFields1 }, 1)
	end,
	sendRobloxFPSMetrics = function(EventContext, CustomFields)
		-- upvalues: Parent (copy), config2 (copy), Frozen (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config2, {
			eventContext = EventContext,
			standardizedFields = Frozen,
			customFields = CustomFields,
			legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
		})
	end,
	eventNames = table.freeze({
		luaIntervalPerformanceTrackerTelemetry = "luaIntervalPerformanceTrackerTelemetry",
		luaScrollFrameBucket = "luaScrollFrameBucket",
		luaScrollSession = "luaScrollSession",
		robloxFPSMetrics = "robloxFPSMetrics"
	})
})