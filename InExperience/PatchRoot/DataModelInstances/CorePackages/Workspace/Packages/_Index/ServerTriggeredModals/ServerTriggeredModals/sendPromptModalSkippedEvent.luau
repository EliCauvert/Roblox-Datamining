-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local TelemetryService = game:GetService("TelemetryService")
local Data = {
	eventName = "PromptModalSkipped",
	description = "Sent when a served prompt modal is not shown",
	links = "",
	backends = {
		require(script:FindFirstAncestor("ServerTriggeredModals").Parent.LoggingProtocol).TelemetryBackends.EventIngest
	},
	throttlingPercentage = game:DefineFastInt("PromptModalSkippedThrottleHundredthsPercent", 10000),
	lastUpdated = { 26, 11, 11 }
}

return function(CustomFields)
	-- upvalues: TelemetryService (copy), Data (copy)
	TelemetryService:LogEvent(Data, {
		standardizedFields = { Enum.TelemetryStandardizedField.AddSessionInfo },
		customFields = CustomFields
	})
end