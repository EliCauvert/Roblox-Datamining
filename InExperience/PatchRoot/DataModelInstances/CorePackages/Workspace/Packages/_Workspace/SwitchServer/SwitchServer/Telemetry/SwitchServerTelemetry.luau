-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local TelemetryService = game:GetService("TelemetryService")
local SwitchServerTelemetryThrottleHundrethsPercent = game:DefineFastInt("SwitchServerTelemetryThrottleHundrethsPercent", 10000)
local Data = {
	SwitchServerButtonActions = {
		eventName = "coreui_switch_server_button_actions",
		description = "Event fired every time the User engages with the People tab switch server button",
		links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/4906123766/Switch+Server+Tech+Spec",
		backends = { "EventIngest" },
		throttlingPercentage = SwitchServerTelemetryThrottleHundrethsPercent,
		lastUpdated = { 7, 15, 26 }
	},
	SwitchServerConfirmationActions = {
		eventName = "coreui_switch_server_confirmation_actions",
		description = "Event fired every time the User engages with the switch server confirmation screen",
		links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/4906123766/Switch+Server+Tech+Spec",
		backends = { "EventIngest" },
		throttlingPercentage = SwitchServerTelemetryThrottleHundrethsPercent,
		lastUpdated = { 7, 15, 26 }
	}
}
local Module = {}
Module.__index = Module

function Module.sendSwitchServerButtonActions(CustomFields)
	-- upvalues: TelemetryService (copy), Data (copy)
	TelemetryService:LogEvent(Data.SwitchServerButtonActions, {
		standardizedFields = {
			Enum.TelemetryStandardizedField.AddPlaceId,
			Enum.TelemetryStandardizedField.AddUniverseId,
			Enum.TelemetryStandardizedField.AddPlaySessionId,
			Enum.TelemetryStandardizedField.AddSessionInfo
		},
		customFields = CustomFields
	})
end

function Module.sendSwitchServerConfirmationActions(CustomFields)
	-- upvalues: TelemetryService (copy), Data (copy)
	TelemetryService:LogEvent(Data.SwitchServerConfirmationActions, {
		standardizedFields = {
			Enum.TelemetryStandardizedField.AddPlaceId,
			Enum.TelemetryStandardizedField.AddUniverseId,
			Enum.TelemetryStandardizedField.AddPlaySessionId,
			Enum.TelemetryStandardizedField.AddSessionInfo
		},
		customFields = CustomFields
	})
end

return Module