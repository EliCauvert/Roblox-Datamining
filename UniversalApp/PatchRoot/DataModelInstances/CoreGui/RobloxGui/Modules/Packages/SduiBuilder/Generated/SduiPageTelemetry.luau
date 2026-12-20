local Parent = script:FindFirstAncestor("SduiBuilder").Parent
local config = {
	eventName = "LuaAppSdui_PageContentSwitched",
	throttlingPercentage = 10000,
	description = "A page with surfacing content mounted its client default mode and the first response asked for the other one: the page switched modes once (one count per route entry)",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 26, 11, 19 })
}
local Tbl = {
	eventName = "Sdui_LoadMoreFromApi",
	description = "Event log for pagination request",
	backends = table.freeze({ "Points", "EventIngest" }),
	lastUpdated = table.freeze({ 26, 1, 9 })
}
local config1 = {
	eventName = "Sdui_MissingRoot",
	description = "Mounted SDUI content has no root after the request deadline and grace period",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 26, 10, 5 })
}
local Tbl1 = {
	eventName = "Sdui_PageLoadTimer",
	description = "Duration for sdui page loading, network requests",
	backends = table.freeze({ "Points", "EventIngest" }),
	lastUpdated = table.freeze({ 25, 11, 18 })
}
local config2 = {
	eventName = "Sdui_PagePayloadSize",
	description = "Payload size for sdui page requests",
	backends = table.freeze({ "RobloxTelemetryStat" }),
	lastUpdated = table.freeze({ 25, 11, 19 })
}
local config3 = {
	eventName = "Sdui_PageStatus",
	description = "Status code for sdui page requests",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 25, 11, 18 })
}
local config4 = {
	eventName = "Sdui_RequestOutcome",
	description = "Terminal outcome of sdui page requests, bucketed by endpoint",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 26, 8, 31 })
}
local config5 = {
	eventName = "Sdui_RequestRetry",
	description = "Retry attempts for sdui page requests, bucketed by endpoint",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 26, 8, 31 })
}
local config6 = {
	eventName = "Sdui_StaleResponseDiscarded",
	description = "SDUI response work discarded after the authenticated account changed",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 26, 10, 6 })
}
local Frozen = table.freeze({ Enum.TelemetryStandardizedField.AddOsInfo })
local Frozen1 = table.freeze({ Enum.TelemetryStandardizedField.AddOsInfo })
local Frozen2 = table.freeze({ Enum.TelemetryStandardizedField.AddOsInfo })
local Frozen3 = table.freeze({ Enum.TelemetryStandardizedField.AddOsInfo })

return table.freeze({
	sendLuaAppSdui_PageContentSwitched = function(CustomFields)
		-- upvalues: Parent (copy), config (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config, { customFields = CustomFields })
	end,
	sduiLoadMoreFromApiConfig = function()
		-- upvalues: Parent (copy), Tbl (copy)
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntSduiLoadMoreFromApiEventHundredthsPercent
		
		return Copy
	end,
	sendSdui_LoadMoreFromApi = function(CustomFields)
		-- upvalues: Parent (copy), Tbl (copy), Frozen (copy)
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntSduiLoadMoreFromApiEventHundredthsPercent
		LogEventFunction(Copy, { standardizedFields = Frozen, customFields = CustomFields })
	end,
	sendSdui_MissingRoot = function(CustomFields)
		-- upvalues: Parent (copy), config1 (copy), Frozen1 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config1, {
			customFields = CustomFields,
			standardizedFields = Frozen1
		})
	end,
	sduiPageLoadTimerConfig = function()
		-- upvalues: Tbl1 (copy), Parent (copy)
		local Copy = table.clone(Tbl1)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntSduiPageTimerEventHundredthsPercent
		
		return Copy
	end,
	sendSdui_PageLoadTimer = function(CustomFields)
		-- upvalues: Parent (copy), Tbl1 (copy), Frozen2 (copy)
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl1)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntSduiPageTimerEventHundredthsPercent
		LogEventFunction(Copy, {
			standardizedFields = Frozen2,
			customFields = CustomFields
		})
	end,
	sendSdui_PagePayloadSize = function(p1, CustomFields)
		-- upvalues: Parent (copy), config2 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logStat(config2, { customFields = CustomFields }, p1)
	end,
	sendSdui_PageStatus = function(CustomFields)
		-- upvalues: Parent (copy), config3 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config3, { customFields = CustomFields })
	end,
	sendSdui_RequestOutcome = function(CustomFields)
		-- upvalues: Parent (copy), config4 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config4, { customFields = CustomFields })
	end,
	sendSdui_RequestRetry = function(CustomFields)
		-- upvalues: Parent (copy), config5 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config5, { customFields = CustomFields })
	end,
	sendSdui_StaleResponseDiscarded = function(CustomFields)
		-- upvalues: Parent (copy), config6 (copy), Frozen3 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config6, {
			customFields = CustomFields,
			standardizedFields = Frozen3
		})
	end,
	eventNames = table.freeze({
		LuaAppSdui_PageContentSwitched = "LuaAppSdui_PageContentSwitched",
		Sdui_LoadMoreFromApi = "Sdui_LoadMoreFromApi",
		Sdui_MissingRoot = "Sdui_MissingRoot",
		Sdui_PageLoadTimer = "Sdui_PageLoadTimer",
		Sdui_PagePayloadSize = "Sdui_PagePayloadSize",
		Sdui_PageStatus = "Sdui_PageStatus",
		Sdui_RequestOutcome = "Sdui_RequestOutcome",
		Sdui_RequestRetry = "Sdui_RequestRetry",
		Sdui_StaleResponseDiscarded = "Sdui_StaleResponseDiscarded"
	})
})