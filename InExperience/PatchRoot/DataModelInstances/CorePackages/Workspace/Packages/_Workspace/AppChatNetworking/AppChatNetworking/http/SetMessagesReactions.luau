-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local HttpService = game:GetService("HttpService")
local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local ChatPlatformBaseUrlModule = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)
local Default = require(AppChatNetworking.url.HttpRequest).default

return function(p1, Conversation_id, Message_id, Emote_id, Current_emote_id)
	-- upvalues: Default (copy), HttpService (copy), ChatPlatformBaseUrlModule (copy)
	return (p1 or Default)(`{ChatPlatformBaseUrlModule}/v1/set-message-reaction`, "POST", {
		postBody = HttpService:JSONEncode({
			conversation_id = Conversation_id,
			message_id = Message_id,
			emote_id = Emote_id,
			current_emote_id = Current_emote_id
		})
	})
end