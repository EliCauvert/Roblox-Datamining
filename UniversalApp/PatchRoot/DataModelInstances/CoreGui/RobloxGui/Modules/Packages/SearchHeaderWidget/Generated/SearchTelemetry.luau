local Parent = script:FindFirstAncestor("SearchHeaderWidget").Parent
local config = {
	eventName = "search",
	throttlingPercentage = 10000,
	description = "Search bar use: the action (open, search or cancel), the keyword, and the page it happened on.",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 12, 17 })
}
local config1 = {
	eventName = "searchClear",
	throttlingPercentage = 10000,
	description = "The search bar's clear button: the keyword that was cleared and the search type.",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 12, 17 })
}
local config2 = {
	eventName = "searchTextTrim",
	throttlingPercentage = 10000,
	description = "The focused search text got shorter: the keyword before and after, and the search type.",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 12, 17 })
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
	sendSearch = function(EventContext, CustomFields)
		-- upvalues: Parent (copy), config (copy), Frozen (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config, {
			eventContext = EventContext,
			standardizedFields = Frozen,
			customFields = CustomFields,
			legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
		})
	end,
	sendSearchClear = function(EventContext, CustomFields)
		-- upvalues: Parent (copy), config1 (copy), Frozen1 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config1, {
			eventContext = EventContext,
			standardizedFields = Frozen1,
			customFields = CustomFields,
			legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
		})
	end,
	sendSearchTextTrim = function(EventContext, CustomFields)
		-- upvalues: Parent (copy), config2 (copy), Frozen2 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config2, {
			eventContext = EventContext,
			standardizedFields = Frozen2,
			customFields = CustomFields,
			legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
		})
	end,
	eventNames = table.freeze({
		search = "search",
		searchClear = "searchClear",
		searchTextTrim = "searchTextTrim"
	})
})