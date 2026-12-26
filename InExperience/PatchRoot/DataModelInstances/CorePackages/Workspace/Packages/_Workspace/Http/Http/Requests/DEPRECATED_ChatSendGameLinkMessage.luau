-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local HttpService = game:GetService("HttpService")
local Http = script:FindFirstAncestor("Http")
local UrlModule = require(Http.Url)
local _ = require(Http.RequestTypes)

return function(Callback, ConversationId, UniverseId, Decorators, IsExperienceInvite, UserId, PlaceId)
	-- upvalues: HttpService (copy), UrlModule (copy)
	assert(Callback, "requestImpl is required")
	assert(ConversationId, "conversationId is required")
	assert(UniverseId, "universeId is required")
	
	return Callback(string.format("%s/send-game-link-message", UrlModule.CHAT_URL), "POST", {
		postBody = HttpService:JSONEncode({
			conversationId = ConversationId,
			universeId = UniverseId,
			decorators = Decorators,
			isExperienceInvite = IsExperienceInvite,
			userId = UserId,
			placeId = PlaceId
		})
	})
end