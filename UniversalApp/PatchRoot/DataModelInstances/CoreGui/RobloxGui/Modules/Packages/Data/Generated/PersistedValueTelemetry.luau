local Parent = script:FindFirstAncestor("Data").Parent
local Tbl = {
	eventName = "discoveryClientAppStorageEmptyCache",
	description = "Cached data not found after omni recommendations fetch fails",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 25, 11, 19 })
}
local Frozen = table.freeze({ Enum.TelemetryStandardizedField.AddSessionInfo })

return table.freeze({
	discoveryClientAppStorageEmptyCacheConfig = function()
		-- upvalues: Parent (copy), Tbl (copy)
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntDiscoveryClientAppStorageGetItemErrorThrottleHundredthsPercent
		
		return Copy
	end,
	sendDiscoveryClientAppStorageEmptyCache = function(CustomFields)
		-- upvalues: Parent (copy), Tbl (copy), Frozen (copy)
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntDiscoveryClientAppStorageGetItemErrorThrottleHundredthsPercent
		LogEventFunction(Copy, { standardizedFields = Frozen, customFields = CustomFields })
	end,
	eventNames = table.freeze({
		discoveryClientAppStorageEmptyCache = "discoveryClientAppStorageEmptyCache"
	})
})