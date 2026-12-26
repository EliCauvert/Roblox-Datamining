-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local HttpService = game:GetService("HttpService")
local UrlModule = require(script.Parent.Parent.Parent.Network.Url)

return function(Callback, ParticipantuserId, _)
	-- upvalues: HttpService (copy), UrlModule (copy)
	return Callback(string.format("%s/start-one-to-one-conversation", UrlModule.CHAT_URL), "POST", {
		postBody = HttpService:JSONEncode({ participantuserId = ParticipantuserId })
	})
end