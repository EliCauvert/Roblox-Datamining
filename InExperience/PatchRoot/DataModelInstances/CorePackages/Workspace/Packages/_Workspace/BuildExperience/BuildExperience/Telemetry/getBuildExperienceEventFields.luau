-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local HttpService = game:GetService("HttpService")
local ChatOpenTelemetry = require(script:FindFirstAncestor("BuildExperience").Parent.DataHydration.CreatorAgentChat).chatOpenTelemetry

return function(EventType, p1, Input)
	-- upvalues: ChatOpenTelemetry (copy), HttpService (copy)
	local ResolveEventIdsResult, ResolveEventIdsResult2 = ChatOpenTelemetry.resolveEventIds(p1.chatOpenId, p1.conversationId, p1.universeId)
	
	return {
		eventType = EventType,
		universeId = p1.universeId,
		placeId = p1.placeId,
		conversationId = p1.conversationId or ResolveEventIdsResult2,
		messageId = p1.messageId,
		turnId = p1.turnId,
		chatOpenId = ResolveEventIdsResult,
		parameters = if Input then HttpService:JSONEncode(Input) else nil
	}
end