-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local TelemetryService = game:GetService("TelemetryService")
local StandardizedFields = {
	Enum.TelemetryStandardizedField.AddPlaceId,
	Enum.TelemetryStandardizedField.AddUniverseId,
	Enum.TelemetryStandardizedField.AddOsInfo,
	Enum.TelemetryStandardizedField.AddSessionInfo
}
local StandardizedFields1 = {
	Enum.TelemetryStandardizedField.AddPlaceId,
	Enum.TelemetryStandardizedField.AddUniverseId,
	Enum.TelemetryStandardizedField.AddOsInfo
}
local Data = {
	eventName = "InExperienceClickoutToggled",
	description = "        This is fired when the in-experience clickout webview is opened or closed.\n\t\thttps://github.rbx.com/Roblox/proto-schemas/pull/9488\n    ",
	backends = { "EventIngest", "Points" },
	throttlingPercentage = game:DefineFastInt("InExperienceClickoutToggledTelemetryThrottleHundredthsPercent", 0),
	lastUpdated = { 26, 1, 28 }
}
local Config = {
	eventName = "InExperienceClickoutToggledCounter",
	description = "\t\tCounter for InExperienceClickoutToggled events.\n\t",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 26, 1, 28 }
}

return {
	logWebviewToggled = function(p1, Flow_id, Target_url)
		-- upvalues: TelemetryService (copy), Data (copy), StandardizedFields (copy), Config (copy), StandardizedFields1 (copy)
		TelemetryService:LogEvent(Data, {
			standardizedFields = StandardizedFields,
			customFields = {
				is_opened = tostring(p1),
				flow_id = Flow_id,
				target_url = Target_url
			}
		})
		TelemetryService:LogCounter(Config, {
			standardizedFields = StandardizedFields1,
			customFields = { is_opened = tostring(p1) }
		}, 1)
	end
}