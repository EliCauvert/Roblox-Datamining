local FriendsTelemetryModule = require(script.Parent.Generated.FriendsTelemetry)
local SendPresenceEventReceiverErrorEventFunction = FriendsTelemetryModule.sendPresenceEventReceiverErrorEvent
local SendPresenceEventReceiverErrorEventCounterFunction = FriendsTelemetryModule.sendPresenceEventReceiverErrorEventCounter
local SendPresencePropagationDelayFunction = FriendsTelemetryModule.sendPresencePropagationDelay
local SendPresencePropagationDelayStatFunction = FriendsTelemetryModule.sendPresencePropagationDelayStat
local SendPresenceRefetchComparisonCountFunction = FriendsTelemetryModule.sendPresenceRefetchComparisonCount
local SendPresenceRefetchComparisonHasMismatchFunction = FriendsTelemetryModule.sendPresenceRefetchComparisonHasMismatch
local SendPresenceRefetchComparisonMismatchFunction = FriendsTelemetryModule.sendPresenceRefetchComparisonMismatch
local SendPresenceRefetchComparisonTotalFunction = FriendsTelemetryModule.sendPresenceRefetchComparisonTotal

return table.freeze({
	sendFriendsSortFeGetAllOnlineFriendsResponse = FriendsTelemetryModule.sendFriendsSortFeGetAllOnlineFriendsResponse,
	sendFriendsSortFeRtnMessage = FriendsTelemetryModule.sendFriendsSortFeRtnMessage,
	sendPresenceRefetchComparison = FriendsTelemetryModule.sendPresenceRefetchComparison,
	logPresencePropagationDelay = function(DeviceCurrentTimestampEpochMs, SessionChangedTimestampEpochMs)
		-- upvalues: SendPresencePropagationDelayStatFunction (copy), SendPresencePropagationDelayFunction (copy)
		SendPresencePropagationDelayStatFunction(DeviceCurrentTimestampEpochMs - SessionChangedTimestampEpochMs)
		SendPresencePropagationDelayFunction({
			deviceCurrentTimestampEpochMs = DeviceCurrentTimestampEpochMs,
			sessionChangedTimestampEpochMs = SessionChangedTimestampEpochMs
		})
	end,
	logPresenceEventReceiverError = function(ErrorMessage)
		-- upvalues: SendPresenceEventReceiverErrorEventCounterFunction (copy), SendPresenceEventReceiverErrorEventFunction (copy)
		SendPresenceEventReceiverErrorEventCounterFunction()
		SendPresenceEventReceiverErrorEventFunction({ errorMessage = ErrorMessage })
	end,
	logPresenceRefetchComparisonCounters = function(p1, p2: number, p3: number)
		-- upvalues: SendPresenceRefetchComparisonTotalFunction (copy), SendPresenceRefetchComparisonCountFunction (copy), SendPresenceRefetchComparisonMismatchFunction (copy), SendPresenceRefetchComparisonHasMismatchFunction (copy)
		SendPresenceRefetchComparisonTotalFunction(p1)
		SendPresenceRefetchComparisonCountFunction()
		
		if p2 > 0 then
			SendPresenceRefetchComparisonMismatchFunction({ mismatchKind = "presenceTypeMismatch" }, p2)
		end
		if p3 > 0 then
			SendPresenceRefetchComparisonMismatchFunction({ mismatchKind = "gameInfoMismatch" }, p3)
		end
		if p2 > 0 or p3 > 0 then
			SendPresenceRefetchComparisonHasMismatchFunction()
		end
	end
})