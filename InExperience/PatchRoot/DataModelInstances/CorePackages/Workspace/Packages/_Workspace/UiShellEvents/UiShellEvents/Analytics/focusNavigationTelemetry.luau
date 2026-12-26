-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("UiShellEvents").Parent
local TelemetryBackends = require(Parent.LoggingProtocol).TelemetryBackends
local _ = require(Parent.FocusNavigationUtils)
local Config = {
	eventName = "KeyboardFocusModeEnteredCounter",
	lastUpdated = "2026-06-22",
	description = "Counts # of sessions that use keyboard mode.",
	backends = { "RobloxTelemetryCounter" }
}
local Config1 = {
	eventName = "KeyboardFocusModeEnteredEvent",
	throttlingPercentage = 10000,
	lastUpdated = "2026-06-22",
	description = "Tracks % of DAUs that use keyboard mode.",
	backends = { "EventIngest" }
}
local Data = {
	eventName = "FocusNavToggledEvent",
	links = "proto-schemas: production/eventstream/console/focus_nav_toggled.proto",
	description = "Fired when the user enters or exits focus navigation. Sent to ingest_proto.focus_nav_toggled.",
	backends = { TelemetryBackends.EventIngest },
	throttlingPercentage = game:DefineFastInt("FocusNavToggledEventThrottleHundredthsPercent", 10000),
	lastUpdated = { 26, 10, 4 }
}
local Data1 = {
	eventName = "ShortcutBarToggle",
	links = "proto-schemas: production/eventstream/console/shortcut_bar_toggle.proto",
	description = "Fired when focus navigation dispatches a shortcut the user pressed to a handler. Sent to ingest_proto.shortcut_bar_toggle.",
	backends = { TelemetryBackends.EventIngest },
	throttlingPercentage = game:DefineFastInt("ShortcutBarToggleThrottleHundredthsPercent", 10000),
	lastUpdated = { 26, 10, 4 }
}
local Data2 = {
	eventName = "FocusNavToggledCounter",
	description = "Counts focus navigation entries and exits by entry and input type.",
	backends = { TelemetryBackends.Counter },
	lastUpdated = { 26, 10, 4 }
}
local Data3 = {
	eventName = "FocusNavShortcutToggleCounter",
	description = "Counts shortcuts used in focus navigation by action and input type.",
	backends = { TelemetryBackends.Counter },
	lastUpdated = { 26, 10, 4 }
}
local Data4 = {
	eventName = "FocusNavToggledPoints",
	description = "Focus navigation entries and exits with page and keyboard details, for Grafana breakdowns.",
	backends = { TelemetryBackends.Points },
	throttlingPercentage = game:DefineFastInt("FocusNavToggledPointsThrottleHundredthsPercent", 10000),
	lastUpdated = { 26, 10, 4 }
}
local Data5 = {
	eventName = "FocusNavShortcutTogglePoints",
	description = "Shortcuts used in focus navigation with button and page, for Grafana breakdowns.",
	backends = { TelemetryBackends.Points },
	throttlingPercentage = game:DefineFastInt("FocusNavShortcutTogglePointsThrottleHundredthsPercent", 10000),
	lastUpdated = { 26, 10, 4 }
}

local function logToAllBackends(Config, Config1, Config2, CustomFields, CustomFields1)
	-- upvalues: TelemetryService (copy)
	TelemetryService:LogEvent(Config, { customFields = CustomFields })
	TelemetryService:LogEvent(Config1, { customFields = CustomFields })
	TelemetryService:LogCounter(Config2, { customFields = CustomFields1 }, 1)
end

local StandardizedFields = {
	Enum.TelemetryStandardizedField.AddOsInfo,
	Enum.TelemetryStandardizedField.AddSessionInfo
}

return {
	logKeyboardFocusModeEntered = function()
		-- upvalues: TelemetryService (copy), Config1 (copy), StandardizedFields (copy), Config (copy)
		TelemetryService:LogEvent(Config1, {
			customFields = {},
			standardizedFields = StandardizedFields
		})
		TelemetryService:LogCounter(Config, {
			customFields = {},
			standardizedFields = StandardizedFields
		})
	end,
	logFocusNavToggled = function(CustomFields)
		-- upvalues: logToAllBackends (copy), Data (copy), Data4 (copy), Data2 (copy)
		logToAllBackends(Data, Data4, Data2, CustomFields, {
			entry = CustomFields.entry,
			input_type = CustomFields.input_type
		})
	end,
	logFocusNavShortcutToggle = function(CustomFields)
		-- upvalues: logToAllBackends (copy), Data1 (copy), Data5 (copy), Data3 (copy)
		logToAllBackends(Data1, Data5, Data3, CustomFields, {
			action = CustomFields.action,
			input_type = CustomFields.input_type
		})
	end
}