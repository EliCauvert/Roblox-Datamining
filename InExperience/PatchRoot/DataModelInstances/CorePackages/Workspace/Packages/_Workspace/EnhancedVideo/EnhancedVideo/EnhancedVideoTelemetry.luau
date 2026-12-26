-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local TelemetryService = game:GetService("TelemetryService")
local StandardizedFields = {
	Enum.TelemetryStandardizedField.AddPlaceId,
	Enum.TelemetryStandardizedField.AddUniverseId,
	Enum.TelemetryStandardizedField.AddOsInfo,
	Enum.TelemetryStandardizedField.AddSessionInfo
}
local Data = {
	eventName = "ServeEnhancedVideoError",
	description = "        This is fired when there is an error calling /serve-enhanced-video.\n    ",
	backends = { "Points" },
	throttlingPercentage = game:DefineFastInt("ServeEnhancedVideoErrorTelemetryThrottleHundredthsPercent", 0),
	lastUpdated = { 26, 3, 20 }
}

return {
	logServeEnhancedVideoError = function(p1)
		-- upvalues: TelemetryService (copy), Data (copy), StandardizedFields (copy)
		TelemetryService:LogEvent(Data, {
			standardizedFields = StandardizedFields,
			customFields = { error = p1 }
		})
	end
}