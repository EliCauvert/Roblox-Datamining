local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local Tbl = {
	eventName = "backToTopClick",
	description = "User clicked the back to top button at the end of a scrollable surface",
	backends = table.freeze({ "EventIngest", "Points" }),
	lastUpdated = table.freeze({ 26, 7, 22 })
}
local Frozen = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})

return table.freeze({
	backToTopClickConfig = function()
		-- upvalues: Parent (copy), Tbl (copy)
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntLuaAppBackToTopClickEventThrottlingHundredthsPercent
		
		return Copy
	end,
	sendBackToTopClick = function(EventContext)
		-- upvalues: Parent (copy), Tbl (copy), Frozen (copy)
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntLuaAppBackToTopClickEventThrottlingHundredthsPercent
		LogEventFunction(Copy, { eventContext = EventContext, standardizedFields = Frozen })
	end,
	eventNames = table.freeze({ backToTopClick = "backToTopClick" })
})