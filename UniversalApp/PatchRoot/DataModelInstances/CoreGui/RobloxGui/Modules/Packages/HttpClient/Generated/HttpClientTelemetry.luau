local Parent = script:FindFirstAncestor("HttpClient").Parent
local config = {
	eventName = "LuaHttpClient_PayloadSize",
	description = "Response payload size for lua-apps http-client HTTP requests",
	backends = table.freeze({ "RobloxTelemetryStat" }),
	lastUpdated = table.freeze({ 26, 5, 29 })
}
local config1 = {
	eventName = "LuaHttpClient_RequestStatus",
	description = "Status code + final state for lua-apps http-client HTTP requests",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 26, 5, 29 })
}
local Tbl = {
	eventName = "LuaHttpClient_RequestTimer",
	description = "Duration for lua-apps http-client HTTP requests, bucketed by analyticsKey",
	backends = table.freeze({ "Points", "EventIngest" }),
	lastUpdated = table.freeze({ 26, 5, 29 })
}
local Frozen = table.freeze({ Enum.TelemetryStandardizedField.AddOsInfo })

return table.freeze({
	sendLuaHttpClient_PayloadSize = function(p1, CustomFields)
		-- upvalues: Parent (copy), config (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logStat(config, { customFields = CustomFields }, p1)
	end,
	sendLuaHttpClient_RequestStatus = function(CustomFields)
		-- upvalues: Parent (copy), config1 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config1, { customFields = CustomFields })
	end,
	luaHttpClientRequestTimerConfig = function()
		-- upvalues: Parent (copy), Tbl (copy)
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntLuaHttpClientRequestTimerEventHundredthsPercent
		
		return Copy
	end,
	sendLuaHttpClient_RequestTimer = function(CustomFields)
		-- upvalues: Parent (copy), Tbl (copy), Frozen (copy)
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntLuaHttpClientRequestTimerEventHundredthsPercent
		LogEventFunction(Copy, { standardizedFields = Frozen, customFields = CustomFields })
	end,
	eventNames = table.freeze({
		LuaHttpClient_PayloadSize = "LuaHttpClient_PayloadSize",
		LuaHttpClient_RequestStatus = "LuaHttpClient_RequestStatus",
		LuaHttpClient_RequestTimer = "LuaHttpClient_RequestTimer"
	})
})