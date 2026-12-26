-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local TelemetryService = game:GetService("TelemetryService")
local FIntCrossExperienceEventThrottleHunderedthsPercent = game:DefineFastInt("FIntCrossExperienceEventThrottleHunderedthsPercent", 10000)

function logEvent(EventName, CustomFields)
	-- upvalues: FIntCrossExperienceEventThrottleHunderedthsPercent (copy), TelemetryService (copy)
	TelemetryService:LogEvent({
		description = "Cross Experience Analytics Events",
		eventName = EventName,
		backends = { "EventIngest" },
		throttlingPercentage = FIntCrossExperienceEventThrottleHunderedthsPercent,
		lastUpdated = { 2025, 6, 30 }
	}, { customFields = CustomFields })
end

return { logEvent = logEvent }