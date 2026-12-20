local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local config = {
	eventName = "gamesPageInteraction",
	throttlingPercentage = 10000,
	description = "Sent when the user taps See All on a games collection (context SeeAll) or picks a sort in the Charts sort dropdown (context SFMenu).",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 11, 11 })
}
local Frozen = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})

return table.freeze({
	sendGamesPageInteraction = function(EventContext, CustomFields)
		-- upvalues: Parent (copy), config (copy), Frozen (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config, {
			eventContext = EventContext,
			standardizedFields = Frozen,
			customFields = CustomFields,
			legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
		})
	end,
	eventNames = table.freeze({ gamesPageInteraction = "gamesPageInteraction" })
})