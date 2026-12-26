-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local SendBuildExperienceEventModule = require(script:FindFirstAncestor("BuildExperience").Telemetry.sendBuildExperienceEvent)
local Config = {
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
local Set = {
	text = true,
	prompt = true,
	content = true,
	body = true,
	message = true
}

return function(p1)
	-- upvalues: SendBuildExperienceEventModule (copy), Config (copy), Set (copy)
	local Send = p1.send or SendBuildExperienceEventModule
	
	return {
		track = function(p2, List)
			-- upvalues: Config (upval), Set (upval), p1 (copy), Send (copy)
			local Setting = Config[p2]
			
			if Setting == nil then return end
			local T = {}
			
			if List ~= nil then
				for i, Value in List do
					if Set[string.lower(i)] ~= true then
						T[i] = tostring(Value)
					end
				end
			end
			Send(Setting, {
				universeId = p1.universeId,
				placeId = p1.placeId,
				conversationId = p1.conversationId()
			}, if next(T) == nil then nil else T)
		end
	}
end