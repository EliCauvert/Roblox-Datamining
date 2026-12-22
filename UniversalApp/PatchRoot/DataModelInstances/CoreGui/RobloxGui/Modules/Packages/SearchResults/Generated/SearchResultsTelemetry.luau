local Parent = script:FindFirstAncestor("SearchResults").Parent
local Tbl = {
	eventName = "playerTileClick",
	description = "Fired when a player tile is clicked in an SDUI collection",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 7, 17 })
}
local Tbl1 = {
	eventName = "queryImpressions",
	description = "Fired when query suggestion items are visible in an SDUI collection",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 6, 24 })
}
local Tbl2 = {
	eventName = "querySuggestionClicked",
	description = "User clicked a query suggestion",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 8, 13 })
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
	playerTileClickConfig = function()
		-- upvalues: Parent (copy), Tbl (copy)
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntSduiPlayerTileClickThrottlingHundredthsPercent
		
		return Copy
	end,
	sendPlayerTileClick = function(EventContext, CustomFields)
		-- upvalues: Parent (copy), Tbl (copy), Frozen (copy)
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntSduiPlayerTileClickThrottlingHundredthsPercent
		LogEventFunction(Copy, {
			eventContext = EventContext,
			standardizedFields = Frozen,
			customFields = CustomFields
		})
	end,
	queryImpressionsConfig = function()
		-- upvalues: Parent (copy), Tbl1 (copy)
		local Copy = table.clone(Tbl1)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntSduiQueryImpressionsThrottlingHundredthsPercent
		
		return Copy
	end,
	sendQueryImpressions = function(EventContext, CustomFields)
		-- upvalues: Parent (copy), Tbl1 (copy), Frozen1 (copy)
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl1)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntSduiQueryImpressionsThrottlingHundredthsPercent
		LogEventFunction(Copy, {
			eventContext = EventContext,
			standardizedFields = Frozen1,
			customFields = CustomFields
		})
	end,
	querySuggestionClickedConfig = function()
		-- upvalues: Parent (copy), Tbl2 (copy)
		local Copy = table.clone(Tbl2)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntQuerySuggestionClickedEventThrottlingHundredthsPercent
		
		return Copy
	end,
	sendQuerySuggestionClicked = function(EventContext, CustomFields)
		-- upvalues: Parent (copy), Tbl2 (copy), Frozen2 (copy)
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl2)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntQuerySuggestionClickedEventThrottlingHundredthsPercent
		LogEventFunction(Copy, {
			eventContext = EventContext,
			standardizedFields = Frozen2,
			customFields = CustomFields
		})
	end,
	eventNames = table.freeze({
		playerTileClick = "playerTileClick",
		queryImpressions = "queryImpressions",
		querySuggestionClicked = "querySuggestionClicked"
	})
})