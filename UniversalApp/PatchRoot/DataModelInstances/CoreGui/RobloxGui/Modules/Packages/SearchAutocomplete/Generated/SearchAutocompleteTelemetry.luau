local Parent = script:FindFirstAncestor("SearchAutocomplete").Parent
local Tbl = {
	eventName = "openSearchResultsWithQueryDeeplink",
	description = "User opened Search Results via SDUI OpenSearchResultsWithQuery",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 6, 17 })
}
local config = {
	eventName = "searchAutocomplete",
	throttlingPercentage = 10000,
	description = "Autocomplete suggestions shown for a typed prefix: the keyword, the previous one, latency, whether they came from the cache, and the debounce in force.",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 12, 14 })
}
local config1 = {
	eventName = "searchSuggestionClicked",
	throttlingPercentage = 10000,
	description = "A suggestion was tapped: the keyword, the suggestions shown, the tapped one's position, name and type.",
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
local Frozen2 = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})

return table.freeze({
	openSearchResultsWithQueryDeeplinkConfig = function()
		-- upvalues: Parent (copy), Tbl (copy)
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntOpenSearchResultsWithQueryDeeplinkEventThrottlingHundredthsPercent
		
		return Copy
	end,
	sendOpenSearchResultsWithQueryDeeplink = function(EventContext, CustomFields)
		-- upvalues: Parent (copy), Tbl (copy), Frozen (copy)
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntOpenSearchResultsWithQueryDeeplinkEventThrottlingHundredthsPercent
		LogEventFunction(Copy, {
			eventContext = EventContext,
			standardizedFields = Frozen,
			customFields = CustomFields
		})
	end,
	sendSearchAutocomplete = function(EventContext, CustomFields)
		-- upvalues: Parent (copy), config (copy), Frozen1 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config, {
			eventContext = EventContext,
			standardizedFields = Frozen1,
			customFields = CustomFields,
			legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
		})
	end,
	sendSearchSuggestionClicked = function(EventContext, CustomFields)
		-- upvalues: Parent (copy), config1 (copy), Frozen2 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config1, {
			eventContext = EventContext,
			standardizedFields = Frozen2,
			customFields = CustomFields,
			legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
		})
	end,
	eventNames = table.freeze({
		openSearchResultsWithQueryDeeplink = "openSearchResultsWithQueryDeeplink",
		searchAutocomplete = "searchAutocomplete",
		searchSuggestionClicked = "searchSuggestionClicked"
	})
})