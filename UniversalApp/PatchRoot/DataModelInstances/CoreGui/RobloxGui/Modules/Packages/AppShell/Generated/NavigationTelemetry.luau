local Parent = script:FindFirstAncestor("AppShell").Parent
local config = {
	eventName = "buttonClick",
	throttlingPercentage = 10000,
	description = "A button press: the context it happened in, the button name and, when several buttons share a name, extra data.",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 11, 9 })
}
local Frozen = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})

return table.freeze({
	sendButtonClick = function(EventContext, CustomFields)
		-- upvalues: Parent (copy), config (copy), Frozen (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config, {
			eventContext = EventContext,
			standardizedFields = Frozen,
			customFields = CustomFields,
			legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
		})
	end,
	eventNames = table.freeze({ buttonClick = "buttonClick" })
})