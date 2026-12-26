-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local TelemetryService = game:GetService("TelemetryService")
local HelpPageThrottleHundredthsPercent = game:DefineFastInt("HelpPageThrottleHundredthsPercent", 0)
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	return (setmetatable({}, Module))
end

Module.telemetryConfigs = {
	helpPageInteraction = {
		eventConfig = {
			eventName = "ingame_menu_action",
			description = "[[Event to track help-page input, orientation, and displayed ability slots.]]",
			backends = { "EventIngest" },
			throttlingPercentage = HelpPageThrottleHundredthsPercent,
			lastUpdated = { 2026, 11, 17 }
		},
		standardizedFields = {
			Enum.TelemetryStandardizedField.AddUniverseId,
			Enum.TelemetryStandardizedField.AddPlaySessionId,
			Enum.TelemetryStandardizedField.AddPlaceId,
			Enum.TelemetryStandardizedField.AddSessionInfo
		}
	}
}

function Module:logHelpPageInteraction(EventContext, CustomFields)
	-- upvalues: Module (copy), TelemetryService (copy)
	TelemetryService:LogEvent(Module.telemetryConfigs.helpPageInteraction.eventConfig, {
		eventContext = EventContext,
		standardizedFields = Module.telemetryConfigs.helpPageInteraction.standardizedFields,
		customFields = CustomFields
	})
end

Module.default = Module.new()

return Module