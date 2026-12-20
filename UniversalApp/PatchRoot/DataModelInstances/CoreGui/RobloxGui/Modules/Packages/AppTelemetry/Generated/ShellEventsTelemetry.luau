local Parent = script:FindFirstAncestor("AppTelemetry").Parent
local config = {
	eventName = "inputTypeChanged",
	throttlingPercentage = 10000,
	description = "Fired on start and when the input method or the connected gamepads change.",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 11, 7 })
}
local config1 = {
	eventName = "uiShellOrientationChanged",
	throttlingPercentage = 10000,
	description = "Fired when device or app orientation changes on mobile.",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 11, 7 })
}
local config2 = {
	eventName = "uiShellStatusBarTapped",
	throttlingPercentage = 10000,
	description = "Fired when the user taps the device status bar; page is the current page.",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 11, 7 })
}
local Frozen = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})
local Frozen1 = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})
local Frozen2 = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})

return table.freeze({
	sendInputTypeChanged = function(EventContext, CustomFields)
		-- upvalues: Parent (copy), config (copy), Frozen (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config, {
			eventContext = EventContext,
			standardizedFields = Frozen,
			customFields = CustomFields,
			legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
		})
	end,
	sendUiShellOrientationChanged = function(EventContext, CustomFields)
		-- upvalues: Parent (copy), config1 (copy), Frozen1 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config1, {
			eventContext = EventContext,
			standardizedFields = Frozen1,
			customFields = CustomFields,
			legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
		})
	end,
	sendUiShellStatusBarTapped = function(EventContext, CustomFields)
		-- upvalues: Parent (copy), config2 (copy), Frozen2 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config2, {
			eventContext = EventContext,
			standardizedFields = Frozen2,
			customFields = CustomFields,
			legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
		})
	end,
	eventNames = table.freeze({
		inputTypeChanged = "inputTypeChanged",
		uiShellOrientationChanged = "uiShellOrientationChanged",
		uiShellStatusBarTapped = "uiShellStatusBarTapped"
	})
})