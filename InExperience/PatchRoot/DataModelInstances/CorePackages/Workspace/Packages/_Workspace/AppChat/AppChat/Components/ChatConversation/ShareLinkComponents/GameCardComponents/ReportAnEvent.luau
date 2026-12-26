-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local GamePlayIntentFunction = require(script:FindFirstAncestor("AppChat").Parent.DiscoveryAnalytics).Events.gamePlayIntent

return function(p1, p2, p3)
	-- upvalues: GamePlayIntentFunction (copy)
	local Data = nil
	local EventIngest = nil
	if p2 == "gamePlayIntent" then
		Data = {
			conversationId = p1.conversationId,
			rootPlaceId = p1.placeId,
			joinAttemptId = p1.joinAttemptId
		}
		EventIngest = p1.eventIngest
	else
		Data = { conversationId = p1.conversationId, placeId = p1.placeId }
		EventIngest = p1.eventStream
	end
	if p2 == "gamePlayIntent" then
		GamePlayIntentFunction(EventIngest, p3, {
			placeId = Data.rootPlaceId,
			rootPlaceId = tonumber(Data.rootPlaceId),
			conversationId = Data.conversationId,
			joinAttemptId = Data.joinAttemptId
		})
	else
		EventIngest:setRBXEventStream(p3, p2, Data)
	end
end