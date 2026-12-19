local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local Tbl = {
	eventName = "feedItemRowDataHitCounter",
	description = "Count the number of times feed item row data is accessible when game impression is sent",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 24, 5, 29 })
}
local Tbl1 = {
	eventName = "feedItemRowDataMissingCounter",
	description = "Count the number of times feed item data is missing when game impression is sent",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 24, 5, 29 })
}

return table.freeze({
	feedItemRowDataHitCounterConfig = function()
		-- upvalues: Tbl (copy), Parent (copy)
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntFeedItemRowDataCounterThrottle
		
		return Copy
	end,
	sendFeedItemRowDataHitCounter = function()
		-- upvalues: Parent (copy), Tbl (copy)
		local LogCounterFunction: (any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntFeedItemRowDataCounterThrottle
		LogCounterFunction(Copy)
	end,
	feedItemRowDataMissingCounterConfig = function()
		-- upvalues: Tbl1 (copy), Parent (copy)
		local Copy = table.clone(Tbl1)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntFeedItemRowDataCounterThrottle
		
		return Copy
	end,
	sendFeedItemRowDataMissingCounter = function()
		-- upvalues: Parent (copy), Tbl1 (copy)
		local LogCounterFunction: (any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter
		local Copy = table.clone(Tbl1)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntFeedItemRowDataCounterThrottle
		LogCounterFunction(Copy)
	end,
	eventNames = table.freeze({
		feedItemRowDataHitCounter = "feedItemRowDataHitCounter",
		feedItemRowDataMissingCounter = "feedItemRowDataMissingCounter"
	})
})