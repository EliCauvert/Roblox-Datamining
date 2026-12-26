-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local TModule = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local StrictInterfaceResult = TModule.strictInterface({ placeId = TModule.string })
local Data = {
	eventName = "requestRefundClick",
	backends = { "EventIngest" },
	throttlingPercentage = game:DefineFastInt("RequestRefundClickThrottleHundredthsPercent", 0),
	lastUpdated = { 26, 4, 24 }
}

return function(CustomFields, EventContext)
	-- upvalues: DiscoveryEventErrorLogger (copy), StrictInterfaceResult (copy), TelemetryService (copy), Data (copy)
	if type(EventContext) ~= "string" or EventContext == "" then
		DiscoveryEventErrorLogger.reportError("RequestRefundClickInvalidInterface", `string eventContext expected, got {type(EventContext)} with value {tostring(EventContext)}`)
	end
	local StrictInterfaceResultResult, StrictInterfaceResultResult2 = StrictInterfaceResult(CustomFields)
	
	if not StrictInterfaceResultResult then
		DiscoveryEventErrorLogger.reportError("RequestRefundClickInvalidInterface", StrictInterfaceResultResult2)
	end
	TelemetryService:LogEvent(Data, {
		eventContext = EventContext,
		standardizedFields = { Enum.TelemetryStandardizedField.AddSessionInfo },
		customFields = CustomFields
	})
end