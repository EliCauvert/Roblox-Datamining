local Parent = script:FindFirstAncestor("NotificationsHeaderWidget").Parent
local config = {
	eventName = "nsOpenCTAShown",
	throttlingPercentage = 10000,
	description = "The bell's unread badge showed a count above 0 (on each count change): the count, the stream version and the route names.",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 12, 20 })
}
local config1 = {
	eventName = "nsOpenContent",
	throttlingPercentage = 10000,
	description = "The bell press: the unread count it showed, the stream version and the route names it was pressed on.",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 12, 20 })
}
local Frozen = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})
local Frozen1 = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})

return table.freeze({
	sendNsOpenCTAShown = function(EventContext, CustomFields)
		-- upvalues: Parent (copy), config (copy), Frozen (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config, {
			eventContext = EventContext,
			standardizedFields = Frozen,
			customFields = CustomFields,
			legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
		})
	end,
	sendNsOpenContent = function(EventContext, CustomFields)
		-- upvalues: Parent (copy), config1 (copy), Frozen1 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config1, {
			eventContext = EventContext,
			standardizedFields = Frozen1,
			customFields = CustomFields,
			legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
		})
	end,
	eventNames = table.freeze({
		nsOpenCTAShown = "nsOpenCTAShown",
		nsOpenContent = "nsOpenContent"
	})
})