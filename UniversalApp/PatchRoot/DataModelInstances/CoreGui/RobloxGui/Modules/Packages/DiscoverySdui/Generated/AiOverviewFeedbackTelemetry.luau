local Parent = script:FindFirstAncestor("DiscoverySdui").Parent
local Tbl = {
	eventName = "aiOverviewExplicitFeedback",
	description = "User submitted or dismissed freeform text feedback on AI Overview",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 6, 24 })
}
local Tbl1 = {
	eventName = "aiOverviewSentiment",
	description = "User tapped thumbs up or down on AI Overview card",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 6, 24 })
}
local Frozen = table.freeze({ Enum.TelemetryStandardizedField.AddSessionInfo })
local Frozen1 = table.freeze({ Enum.TelemetryStandardizedField.AddSessionInfo })

return table.freeze({
	aiOverviewExplicitFeedbackConfig = function()
		-- upvalues: Parent (copy), Tbl (copy)
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntAiOverviewExplicitFeedbackThrottleHundrethsPercent
		
		return Copy
	end,
	sendAiOverviewExplicitFeedback = function(EventContext, CustomFields)
		-- upvalues: Parent (copy), Tbl (copy), Frozen (copy)
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntAiOverviewExplicitFeedbackThrottleHundrethsPercent
		LogEventFunction(Copy, {
			eventContext = EventContext,
			standardizedFields = Frozen,
			customFields = CustomFields
		})
	end,
	aiOverviewSentimentConfig = function()
		-- upvalues: Parent (copy), Tbl1 (copy)
		local Copy = table.clone(Tbl1)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntAiOverviewSentimentThrottleHundrethsPercent
		
		return Copy
	end,
	sendAiOverviewSentiment = function(EventContext, CustomFields)
		-- upvalues: Parent (copy), Tbl1 (copy), Frozen1 (copy)
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl1)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntAiOverviewSentimentThrottleHundrethsPercent
		LogEventFunction(Copy, {
			eventContext = EventContext,
			standardizedFields = Frozen1,
			customFields = CustomFields
		})
	end,
	eventNames = table.freeze({
		aiOverviewExplicitFeedback = "aiOverviewExplicitFeedback",
		aiOverviewSentiment = "aiOverviewSentiment"
	})
})