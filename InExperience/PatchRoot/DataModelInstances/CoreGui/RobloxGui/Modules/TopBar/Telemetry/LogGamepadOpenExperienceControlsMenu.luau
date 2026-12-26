-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local TelemetryService = game:GetService("TelemetryService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local FFlagLoggingGamepadOpenExpControlsMenuModule = require(script.Parent.Parent.Flags.FFlagLoggingGamepadOpenExpControlsMenu)
local TelemetryServicePlaySessionInfoEnabledEngineFeature = game:GetEngineFeature("TelemetryServicePlaySessionInfoEnabled")
local Data = {
	eventName = "coreui_gamepad_toggle_exp_controls",
	description = "Event fired from the client every time Experience Controls Menu is toggled open/closed",
	links = "https://github.rbx.com/Roblox/proto-schemas/pull/5750",
	backends = { "EventIngest" },
	throttlingPercentage = game:DefineFastInt("GamepadOpenExperienceControlsMenuThrottleHundrethsPercent", 0),
	lastUpdated = { 25, 4, 25 }
}

return function(p1)
	-- upvalues: FFlagLoggingGamepadOpenExpControlsMenuModule (copy), TelemetryServicePlaySessionInfoEnabledEngineFeature (copy), RbxAnalyticsService (copy), TelemetryService (copy), Data (copy)
	if not FFlagLoggingGamepadOpenExpControlsMenuModule then return end
	local StandardizedFields = nil
	local CustomFields = nil
	if TelemetryServicePlaySessionInfoEnabledEngineFeature then
		StandardizedFields = {
			Enum.TelemetryStandardizedField.AddPlaceId,
			Enum.TelemetryStandardizedField.AddUniverseId,
			Enum.TelemetryStandardizedField.AddPlaySessionId,
			Enum.TelemetryStandardizedField.AddSessionInfo
		}
		CustomFields = { is_toggle_open = tostring(p1) }
	else
		StandardizedFields = {
			Enum.TelemetryStandardizedField.AddPlaceId,
			Enum.TelemetryStandardizedField.AddUniverseId,
			Enum.TelemetryStandardizedField.AddSessionInfo
		}
		CustomFields = {
			is_toggle_open = tostring(p1),
			playsessionid = RbxAnalyticsService:GetPlaySessionId()
		}
	end
	TelemetryService:LogEvent(Data, {
		standardizedFields = StandardizedFields,
		customFields = CustomFields
	})
end