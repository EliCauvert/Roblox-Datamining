local Parent = script:FindFirstAncestor("Friends").Parent
local Tbl = {
	eventName = "FriendsSortFeFindFriendsResponse",
	description = "User making a request to /FindFriends",
	links = "https://docs.google.com/document/d/1uRCdl8pEuiW9wDiOTL39JPMGLhgxtpvVgiXovE8Xof4",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 2026, 6, 18 })
}
local Tbl1 = {
	eventName = "FriendsSortFeGetAllOnlineFriendsResponse",
	description = "User making a request to /GetAllOnlineFriends",
	links = "https://docs.google.com/document/d/1uRCdl8pEuiW9wDiOTL39JPMGLhgxtpvVgiXovE8Xof4",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 2026, 6, 18 })
}
local Tbl2 = {
	eventName = "FriendsSortFeRtnMessage",
	description = "User received an rtn message v2",
	links = "https://docs.google.com/document/d/1uRCdl8pEuiW9wDiOTL39JPMGLhgxtpvVgiXovE8Xof4",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 2026, 6, 18 })
}
local Tbl3 = {
	eventName = "PresenceEventReceiverErrorEvent",
	description = "Report errors in presence event receiver",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 25, 9, 5 })
}
local config = {
	eventName = "PresenceEventReceiverErrorEvent",
	description = "Counter to track errors in PresenceEventReceiver",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 2025, 9, 4 })
}
local config1 = {
	eventName = "PresencePropagationDelay",
	throttlingPercentage = 10000,
	description = "The delay between a friend's presence session change and its realtime arrival on the device.",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 11, 15 })
}

local function presencePropagationDelayStatConfig()
	-- upvalues: Parent (copy)
	return {
		throttlingPercentage = 10000,
		description = "Delay (ms) between a friend's presence session change and its realtime arrival on the device",
		eventName = require(Parent.PlatformFlags.hostFlags)().FStringPresencePropagationDelayMetricName,
		backends = table.freeze({ "RobloxTelemetryStat" }),
		lastUpdated = table.freeze({ 26, 11, 15 })
	}
end

local Tbl4 = {
	eventName = "PresenceRefetchComparison",
	description = "Logs cached and refetched online-friend presences plus the count of friends cached on the client",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 2026, 9, 16 })
}
local Tbl5 = {
	eventName = "PresenceRefetchComparisonCount",
	description = "Increments once for each presence refetch comparison",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 2026, 9, 22 })
}
local Tbl6 = {
	eventName = "PresenceRefetchComparisonHasMismatch",
	description = "Increments once when a presence refetch comparison has at least one mismatch",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 2026, 9, 22 })
}
local Tbl7 = {
	eventName = "PresenceRefetchComparisonMismatch",
	description = "Increments labeled presence-type or in-game location mismatches from a presence refetch comparison",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 2026, 9, 22 })
}
local Tbl8 = {
	eventName = "PresenceRefetchComparisonTotal",
	description = "Increments by fetched friends count for each presence refetch comparison",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 2026, 9, 22 })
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
	friendsSortFeFindFriendsResponseConfig = function()
		-- upvalues: Parent (copy), Tbl (copy)
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntFriendsCommonAnalyticsThrottlingThousandths
		
		return Copy
	end,
	sendFriendsSortFeFindFriendsResponse = function(CustomFields)
		-- upvalues: Parent (copy), Tbl (copy)
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntFriendsCommonAnalyticsThrottlingThousandths
		LogEventFunction(Copy, { customFields = CustomFields })
	end,
	friendsSortFeGetAllOnlineFriendsResponseConfig = function()
		-- upvalues: Parent (copy), Tbl1 (copy)
		local Copy = table.clone(Tbl1)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntFriendsCommonAnalyticsThrottlingThousandths
		
		return Copy
	end,
	sendFriendsSortFeGetAllOnlineFriendsResponse = function(CustomFields)
		-- upvalues: Parent (copy), Tbl1 (copy)
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl1)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntFriendsCommonAnalyticsThrottlingThousandths
		LogEventFunction(Copy, { customFields = CustomFields })
	end,
	friendsSortFeRtnMessageConfig = function()
		-- upvalues: Parent (copy), Tbl2 (copy)
		local Copy = table.clone(Tbl2)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntFriendsCommonAnalyticsThrottlingThousandths
		
		return Copy
	end,
	sendFriendsSortFeRtnMessage = function(CustomFields)
		-- upvalues: Parent (copy), Tbl2 (copy)
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl2)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntFriendsCommonAnalyticsThrottlingThousandths
		LogEventFunction(Copy, { customFields = CustomFields })
	end,
	presenceEventReceiverErrorEventConfig = function()
		-- upvalues: Parent (copy), Tbl3 (copy)
		local Copy = table.clone(Tbl3)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntPresenceEventReceiverErrorEventThrottleHundrethsPercent
		
		return Copy
	end,
	sendPresenceEventReceiverErrorEvent = function(CustomFields)
		-- upvalues: Parent (copy), Tbl3 (copy)
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl3)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntPresenceEventReceiverErrorEventThrottleHundrethsPercent
		LogEventFunction(Copy, { customFields = CustomFields })
	end,
	sendPresenceEventReceiverErrorEventCounter = function()
		-- upvalues: Parent (copy), config (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config)
	end,
	sendPresencePropagationDelay = function(CustomFields)
		-- upvalues: Parent (copy), config1 (copy), Frozen (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config1, {
			eventContext = "PresenceEventReceiver",
			standardizedFields = Frozen,
			customFields = CustomFields,
			legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
		})
	end,
	presencePropagationDelayStatConfig = presencePropagationDelayStatConfig,
	sendPresencePropagationDelayStat = function(p1)
		-- upvalues: Parent (copy), presencePropagationDelayStatConfig (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logStat(presencePropagationDelayStatConfig(), {}, p1)
	end,
	presenceRefetchComparisonConfig = function()
		-- upvalues: Parent (copy), Tbl4 (copy)
		local Copy = table.clone(Tbl4)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntPresenceRefetchTelemetryThrottleHundredthsPercent
		
		return Copy
	end,
	sendPresenceRefetchComparison = function(CustomFields)
		-- upvalues: Parent (copy), Tbl4 (copy), Frozen1 (copy)
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl4)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntPresenceRefetchTelemetryThrottleHundredthsPercent
		LogEventFunction(Copy, {
			eventContext = "presenceRefetchTelemetry",
			standardizedFields = Frozen1,
			customFields = CustomFields
		})
	end,
	presenceRefetchComparisonCountConfig = function()
		-- upvalues: Parent (copy), Tbl5 (copy)
		local Copy = table.clone(Tbl5)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntPresenceRefetchTelemetryThrottleHundredthsPercent
		
		return Copy
	end,
	sendPresenceRefetchComparisonCount = function()
		-- upvalues: Parent (copy), Tbl5 (copy)
		local LogCounterFunction: (any, any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter
		local Copy = table.clone(Tbl5)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntPresenceRefetchTelemetryThrottleHundredthsPercent
		LogCounterFunction(Copy, nil, 1)
	end,
	presenceRefetchComparisonHasMismatchConfig = function()
		-- upvalues: Parent (copy), Tbl6 (copy)
		local Copy = table.clone(Tbl6)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntPresenceRefetchTelemetryThrottleHundredthsPercent
		
		return Copy
	end,
	sendPresenceRefetchComparisonHasMismatch = function()
		-- upvalues: Parent (copy), Tbl6 (copy)
		local LogCounterFunction: (any, any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter
		local Copy = table.clone(Tbl6)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntPresenceRefetchTelemetryThrottleHundredthsPercent
		LogCounterFunction(Copy, nil, 1)
	end,
	presenceRefetchComparisonMismatchConfig = function()
		-- upvalues: Parent (copy), Tbl7 (copy)
		local Copy = table.clone(Tbl7)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntPresenceRefetchTelemetryThrottleHundredthsPercent
		
		return Copy
	end,
	sendPresenceRefetchComparisonMismatch = function(CustomFields, p1)
		-- upvalues: Parent (copy), Tbl7 (copy)
		local LogCounterFunction: (any, any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter
		local Copy = table.clone(Tbl7)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntPresenceRefetchTelemetryThrottleHundredthsPercent
		LogCounterFunction(Copy, { customFields = CustomFields }, p1)
	end,
	presenceRefetchComparisonTotalConfig = function()
		-- upvalues: Parent (copy), Tbl8 (copy)
		local Copy = table.clone(Tbl8)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntPresenceRefetchTelemetryThrottleHundredthsPercent
		
		return Copy
	end,
	sendPresenceRefetchComparisonTotal = function(p1)
		-- upvalues: Parent (copy), Tbl8 (copy)
		local LogCounterFunction: (any, any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter
		local Copy = table.clone(Tbl8)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntPresenceRefetchTelemetryThrottleHundredthsPercent
		LogCounterFunction(Copy, nil, p1)
	end,
	eventNames = table.freeze({
		FriendsSortFeFindFriendsResponse = "FriendsSortFeFindFriendsResponse",
		FriendsSortFeGetAllOnlineFriendsResponse = "FriendsSortFeGetAllOnlineFriendsResponse",
		FriendsSortFeRtnMessage = "FriendsSortFeRtnMessage",
		PresenceEventReceiverErrorEvent = "PresenceEventReceiverErrorEvent",
		PresencePropagationDelay = "PresencePropagationDelay",
		PresenceRefetchComparison = "PresenceRefetchComparison",
		PresenceRefetchComparisonCount = "PresenceRefetchComparisonCount",
		PresenceRefetchComparisonHasMismatch = "PresenceRefetchComparisonHasMismatch",
		PresenceRefetchComparisonMismatch = "PresenceRefetchComparisonMismatch",
		PresenceRefetchComparisonTotal = "PresenceRefetchComparisonTotal"
	})
})