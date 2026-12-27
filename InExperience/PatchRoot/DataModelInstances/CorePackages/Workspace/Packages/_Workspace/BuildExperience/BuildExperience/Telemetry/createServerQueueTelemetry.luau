local SendBuildExperienceEventModule = require(script:FindFirstAncestor("BuildExperience").Telemetry.sendBuildExperienceEvent)
local config = {
	mode = "SERVER_QUEUE_MODE",
	enqueued = "SERVER_QUEUE_ENQUEUED",
	edited = "SERVER_QUEUE_EDITED",
	removed = "SERVER_QUEUE_REMOVED",
	reordered = "SERVER_QUEUE_REORDERED",
	sent = "SERVER_QUEUE_SENT",
	send_now = "SERVER_QUEUE_SEND_NOW",
	paused = "SERVER_QUEUE_PAUSED",
	resumed = "SERVER_QUEUE_RESUMED",
	claim_conflict = "SERVER_QUEUE_CLAIM_CONFLICT",
	unavailable = "SERVER_QUEUE_UNAVAILABLE",
	abandoned = "SERVER_QUEUE_ABANDONED",
	send_now_gave_up = "SERVER_QUEUE_SEND_NOW_GAVE_UP",
	outbox_dropped = "SERVER_QUEUE_OUTBOX_DROPPED"
}
local config1 = {
	text = true,
	prompt = true,
	content = true,
	body = true,
	message = true
}

return function(p1)
	-- upvalues: SendBuildExperienceEventModule (copy), config (copy), config1 (copy)
	local Send = p1.send or SendBuildExperienceEventModule
	
	return {
		track = function(p2, List)
			-- upvalues: config (upval), config1 (upval), p1 (copy), Send (copy)
			local Entry = config[p2]
			
			if Entry == nil then return end
			local t = {}
			
			if List ~= nil then
				for i, value in List do
					if config1[string.lower(i)] ~= true then
						t[i] = tostring(value)
					end
				end
			end
			Send(Entry, {
				universeId = p1.universeId,
				placeId = p1.placeId,
				conversationId = p1.conversationId()
			}, if next(t) == nil then nil else t)
		end
	}
end