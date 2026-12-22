local Parent = script:FindFirstAncestor("TimeToInteractiveTracker").Parent
local config = {
	eventName = "LuaAppNavTTIDiscarded",
	description = "NavigateTo_ TTI samples dropped instead of sent, labeled by metricName and reason (superseded, backgrounded, joinAttempt, lateFrame). superseded, backgrounded and joinAttempt skip starts that never committed a navigation.",
	links = "",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 2026, 11, 10 })
}

local function latencyStatConfig(EventName)
	return {
		description = "Stat to track Time-To-Interactive (TTI) latency metrics.",
		links = "",
		eventName = EventName,
		backends = table.freeze({ "RobloxTelemetryStat" }),
		lastUpdated = table.freeze({ 2026, 1, 14 })
	}
end

local function metricsEventConfig()
	-- upvalues: Parent (copy)
	return {
		throttlingPercentage = 10000,
		description = "TTI metrics row per sent TTI event to EventStream (Superset/DB), table and context named by FStringTTIMetricsTableName.",
		eventName = require(Parent.PlatformFlags.hostFlags)().FStringTTIMetricsTableName,
		backends = table.freeze({ "EventIngest" }),
		lastUpdated = table.freeze({ 26, 11, 16 })
	}
end

local config1 = {
	eventName = "ua_page_load_time",
	description = "Raw per-page-load TTI event to Elasticsearch (Points) for exact-percentile PLT dashboards.",
	links = "",
	backends = table.freeze({ "Points" }),
	lastUpdated = table.freeze({ 2026, 9, 3 })
}
local Frozen = table.freeze({ Enum.TelemetryStandardizedField.AddSessionInfo })

return table.freeze({
	sendLuaAppNavTTIDiscarded = function(CustomFields)
		-- upvalues: Parent (copy), config (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config, { customFields = CustomFields }, 1)
	end,
	latencyStatConfig = latencyStatConfig,
	sendLatencyStat = function(EventName, p1, CustomFields)
		-- upvalues: Parent (copy), latencyStatConfig (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logStat(latencyStatConfig(EventName), { customFields = CustomFields }, p1)
	end,
	metricsEventConfig = metricsEventConfig,
	sendMetricsEvent = function(CustomFields)
		-- upvalues: Parent (copy), metricsEventConfig (copy), Frozen (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(metricsEventConfig(), {
			eventContext = require(Parent.PlatformFlags.hostFlags)().FStringTTIMetricsTableName,
			standardizedFields = Frozen,
			customFields = CustomFields
		})
	end,
	sendUa_page_load_time = function(CustomFields, p1)
		-- upvalues: Parent (copy), config1 (copy)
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
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config1, { customFields = CustomFields1 })
	end,
	eventNames = table.freeze({
		LuaAppNavTTIDiscarded = "LuaAppNavTTIDiscarded",
		ua_page_load_time = "ua_page_load_time"
	})
})