-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local TelemetryService = game:GetService("TelemetryService")
local LuaAppItemImpressionsEventThrottlingHundredthsPercent = game:DefineFastInt("LuaAppItemImpressionsEventThrottlingHundredthsPercent", 10000)

return function(EventName, EventContext, CustomFields)
	-- upvalues: TelemetryService (copy), LuaAppItemImpressionsEventThrottlingHundredthsPercent (copy)
	TelemetryService:LogEvent({
		eventName = EventName,
		backends = { "EventIngest", "Points" },
		throttlingPercentage = LuaAppItemImpressionsEventThrottlingHundredthsPercent,
		lastUpdated = { 26, 3, 17 },
		description = `SDUI custom impression event: {EventName}`
	}, {
		eventContext = EventContext,
		standardizedFields = {
			Enum.TelemetryStandardizedField.AddSessionInfo,
			Enum.TelemetryStandardizedField.AddOsInfo
		},
		customFields = CustomFields
	})
end