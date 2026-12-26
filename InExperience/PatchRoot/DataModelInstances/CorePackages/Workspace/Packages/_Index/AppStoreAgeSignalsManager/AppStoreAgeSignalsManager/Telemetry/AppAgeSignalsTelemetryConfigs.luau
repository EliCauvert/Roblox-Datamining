-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local TelemetryService = game:GetService("TelemetryService")
local EnableAppAgeSignalsErrorTelemetry = game:DefineFastFlag("EnableAppAgeSignalsErrorTelemetry", false)
local Config = {
	ErrorCounter = {
		eventName = "AppAgeSignalsErrorCounter",
		description = "Error counter for app age signals collection flow",
		backends = { "RobloxTelemetryCounter" },
		lastUpdated = { 2026, 3, 4 }
	},
	ErrorEvent = {
		eventName = "AppAgeSignalsError",
		throttlingPercentage = 10000,
		description = "Error event for app age signals collection flow",
		backends = { "EventIngest" },
		lastUpdated = { 2026, 3, 4 }
	}
}

return {
	reportError = function(p1)
		-- upvalues: EnableAppAgeSignalsErrorTelemetry (copy), TelemetryService (copy), Config (copy)
		if EnableAppAgeSignalsErrorTelemetry then
			TelemetryService:LogCounter(Config.ErrorCounter, {
				customFields = { error = p1.error, signalSource = p1.signalSource }
			}, 1)
			TelemetryService:LogEvent(Config.ErrorEvent, {
				standardizedFields = {
					Enum.TelemetryStandardizedField.AddSessionInfo,
					Enum.TelemetryStandardizedField.AddOsInfo
				},
				customFields = { error = p1.error, signalSource = p1.signalSource }
			})
		end
	end
}