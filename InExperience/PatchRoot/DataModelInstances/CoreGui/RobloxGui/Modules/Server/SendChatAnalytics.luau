-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")

return function(EventName, AdditionalArgs)
	-- upvalues: RbxAnalyticsService (copy)
	if not AdditionalArgs then
		AdditionalArgs = {}
	end
	assert(AdditionalArgs ~= nil, "eventTable must not be nil")
	AdditionalArgs.gameId = tostring(game.GameId)
	AdditionalArgs.placeId = tostring(game.PlaceId)
	RbxAnalyticsService:SendEventDeferred("rcc", "lua_chat_system", EventName, AdditionalArgs)
end