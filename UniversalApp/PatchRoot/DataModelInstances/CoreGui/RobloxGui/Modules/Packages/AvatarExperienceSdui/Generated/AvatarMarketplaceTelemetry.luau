local Parent = script:FindFirstAncestor("AvatarExperienceSdui").Parent
local config = {
	eventName = "marketplaceOrganicFELog",
	throttlingPercentage = 10000,
	description = "A click on an avatar marketplace item widget (a try-on selection)",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 12, 14 })
}
local config1 = {
	eventName = "unifiedEventLog",
	throttlingPercentage = 10000,
	description = "A marketplace unified event: a try-on item selection from a discovery surface",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 12, 14 })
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
	sendMarketplaceOrganicFELog = function(EventContext, CustomFields)
		-- upvalues: Parent (copy), config (copy), Frozen (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config, {
			eventContext = EventContext,
			standardizedFields = Frozen,
			customFields = CustomFields,
			legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
		})
	end,
	sendUnifiedEventLog = function(CustomFields)
		-- upvalues: Parent (copy), config1 (copy), Frozen1 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config1, {
			eventContext = "unifiedEventLog",
			standardizedFields = Frozen1,
			customFields = CustomFields,
			legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
		})
	end,
	eventNames = table.freeze({
		marketplaceOrganicFELog = "marketplaceOrganicFELog",
		unifiedEventLog = "unifiedEventLog"
	})
})