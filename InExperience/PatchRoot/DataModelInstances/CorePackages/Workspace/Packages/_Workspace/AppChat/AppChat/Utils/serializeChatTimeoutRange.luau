local _ = require(script:FindFirstAncestor("AppChat").Parent.AppChatNetworking)

return function(p1, p2)
	local _DateTime = DateTime.now()
	
	return {
		endTimestamp = math.clamp((p2 or _DateTime.UnixTimestamp) + p1.time_remaining, -17987443200, 253402300799),
		decisionEventId = p1.decision_event_id,
		duration = math.clamp((DateTime.fromIsoDate(p1.end_time) or _DateTime).UnixTimestamp - (DateTime.fromIsoDate(p1.start_time) or _DateTime).UnixTimestamp, 0, 253402300799),
		requiresAcknowledgement = p1.requires_acknowledgement == true
	}
end