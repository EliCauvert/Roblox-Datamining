local Parent = script:FindFirstAncestor("AppTelemetry").Parent
local config = {
	eventName = "FocusNavShortcutToggleCounter",
	description = "Counts shortcuts used in focus navigation by action and input type.",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 26, 10, 4 })
}
local Tbl = {
	eventName = "FocusNavShortcutTogglePoints",
	description = "Shortcuts used in focus navigation with button and page, for Grafana breakdowns.",
	backends = table.freeze({ "Points" }),
	lastUpdated = table.freeze({ 26, 10, 4 })
}
local config1 = {
	eventName = "FocusNavToggledCounter",
	description = "Counts focus navigation entries and exits by entry and input type.",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 26, 10, 4 })
}
local Tbl1 = {
	eventName = "FocusNavToggledEvent",
	description = "Fired when the user enters or exits focus navigation. Sent to ingest_proto.focus_nav_toggled.",
	links = "proto-schemas: production/eventstream/console/focus_nav_toggled.proto",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 10, 4 })
}
local Tbl2 = {
	eventName = "FocusNavToggledPoints",
	description = "Focus navigation entries and exits with page and keyboard details, for Grafana breakdowns.",
	backends = table.freeze({ "Points" }),
	lastUpdated = table.freeze({ 26, 10, 4 })
}
local config2 = {
	eventName = "GlobalAutoFocusFailureCounter",
	throttlingPercentage = 10000,
	description = "Records the number of times we detect global autofocus failing. If focus is re-gained, this re-enables the app to increment the counter again.",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 26, 6, 17 })
}
local config3 = {
	eventName = "GlobalAutoFocusFailureEvent",
	throttlingPercentage = 10000,
	description = "Records data associated with global autofocus failing. If focus is re-gained, this re-enables the app to send another event.",
	backends = table.freeze({ "Points" }),
	lastUpdated = table.freeze({ 26, 6, 17 })
}
local config4 = {
	eventName = "GlobalAutoFocusRecoveryCounter",
	throttlingPercentage = 10000,
	description = "Records the number of times we detect global autofocus recovery. If focus is regained then and lost again, this re-enables the app to increment the counter again.",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 26, 6, 17 })
}
local config5 = {
	eventName = "KeyboardFocusModeEnteredCounter",
	lastUpdated = "2026-06-22",
	description = "Counts # of sessions that use keyboard mode.",
	backends = table.freeze({ "RobloxTelemetryCounter" })
}
local config6 = {
	eventName = "KeyboardFocusModeEnteredEvent",
	throttlingPercentage = 10000,
	lastUpdated = "2026-06-22",
	description = "Tracks % of DAUs that use keyboard mode.",
	backends = table.freeze({ "EventIngest" })
}
local Tbl3 = {
	eventName = "ShortcutBarToggle",
	description = "Fired when focus navigation dispatches a shortcut the user pressed to a handler. Sent to ingest_proto.shortcut_bar_toggle.",
	links = "proto-schemas: production/eventstream/console/shortcut_bar_toggle.proto",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 10, 4 })
}
local Frozen = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})
local Frozen1 = table.freeze({
	Enum.TelemetryStandardizedField.AddOsInfo,
	Enum.TelemetryStandardizedField.AddSessionInfo
})
local Frozen2 = table.freeze({
	Enum.TelemetryStandardizedField.AddOsInfo,
	Enum.TelemetryStandardizedField.AddSessionInfo
})

return table.freeze({
	sendFocusNavShortcutToggleCounter = function(CustomFields)
		-- upvalues: Parent (copy), config (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config, { customFields = CustomFields }, 1)
	end,
	focusNavShortcutTogglePointsConfig = function()
		-- upvalues: Parent (copy), Tbl (copy)
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntFocusNavShortcutTogglePointsThrottleHundredthsPercent
		
		return Copy
	end,
	sendFocusNavShortcutTogglePoints = function(CustomFields)
		-- upvalues: Parent (copy), Tbl (copy)
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntFocusNavShortcutTogglePointsThrottleHundredthsPercent
		LogEventFunction(Copy, { customFields = CustomFields })
	end,
	sendFocusNavToggledCounter = function(CustomFields)
		-- upvalues: Parent (copy), config1 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config1, { customFields = CustomFields }, 1)
	end,
	focusNavToggledEventConfig = function()
		-- upvalues: Parent (copy), Tbl1 (copy)
		local Copy = table.clone(Tbl1)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntFocusNavToggledEventThrottleHundredthsPercent
		
		return Copy
	end,
	sendFocusNavToggledEvent = function(CustomFields)
		-- upvalues: Parent (copy), Tbl1 (copy)
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl1)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntFocusNavToggledEventThrottleHundredthsPercent
		LogEventFunction(Copy, { customFields = CustomFields })
	end,
	focusNavToggledPointsConfig = function()
		-- upvalues: Parent (copy), Tbl2 (copy)
		local Copy = table.clone(Tbl2)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntFocusNavToggledPointsThrottleHundredthsPercent
		
		return Copy
	end,
	sendFocusNavToggledPoints = function(CustomFields)
		-- upvalues: Parent (copy), Tbl2 (copy)
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl2)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntFocusNavToggledPointsThrottleHundredthsPercent
		LogEventFunction(Copy, { customFields = CustomFields })
	end,
	sendGlobalAutoFocusFailureCounter = function(CustomFields)
		-- upvalues: Parent (copy), config2 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config2, { customFields = CustomFields })
	end,
	sendGlobalAutoFocusFailureEvent = function(CustomFields, p1)
		-- upvalues: Parent (copy), config3 (copy), Frozen (copy)
		local CustomFields1 = CustomFields
		
		if p1 ~= nil then
			local t = {}
			
			for _, value in { p1, CustomFields } do
				for i, value1 in value do
					t[i] = value1
				end
			end
			CustomFields1 = t
		end
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config3, {
			standardizedFields = Frozen,
			customFields = CustomFields1
		})
	end,
	sendGlobalAutoFocusRecoveryCounter = function()
		-- upvalues: Parent (copy), config4 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config4)
	end,
	sendKeyboardFocusModeEnteredCounter = function()
		-- upvalues: Parent (copy), config5 (copy), Frozen1 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config5, { customFields = {}, standardizedFields = Frozen1 })
	end,
	sendKeyboardFocusModeEnteredEvent = function(CustomFields)
		-- upvalues: Parent (copy), config6 (copy), Frozen2 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config6, {
			standardizedFields = Frozen2,
			customFields = CustomFields
		})
	end,
	shortcutBarToggleConfig = function()
		-- upvalues: Parent (copy), Tbl3 (copy)
		local Copy = table.clone(Tbl3)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntShortcutBarToggleThrottleHundredthsPercent
		
		return Copy
	end,
	sendShortcutBarToggle = function(CustomFields)
		-- upvalues: Parent (copy), Tbl3 (copy)
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl3)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntShortcutBarToggleThrottleHundredthsPercent
		LogEventFunction(Copy, { customFields = CustomFields })
	end,
	eventNames = table.freeze({
		FocusNavShortcutToggleCounter = "FocusNavShortcutToggleCounter",
		FocusNavShortcutTogglePoints = "FocusNavShortcutTogglePoints",
		FocusNavToggledCounter = "FocusNavToggledCounter",
		FocusNavToggledEvent = "FocusNavToggledEvent",
		FocusNavToggledPoints = "FocusNavToggledPoints",
		GlobalAutoFocusFailureCounter = "GlobalAutoFocusFailureCounter",
		GlobalAutoFocusFailureEvent = "GlobalAutoFocusFailureEvent",
		GlobalAutoFocusRecoveryCounter = "GlobalAutoFocusRecoveryCounter",
		KeyboardFocusModeEnteredCounter = "KeyboardFocusModeEnteredCounter",
		KeyboardFocusModeEnteredEvent = "KeyboardFocusModeEnteredEvent",
		ShortcutBarToggle = "ShortcutBarToggle"
	})
})