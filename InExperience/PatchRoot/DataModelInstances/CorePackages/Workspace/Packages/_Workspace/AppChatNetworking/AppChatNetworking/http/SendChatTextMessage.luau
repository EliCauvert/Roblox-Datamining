-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local HttpService = game:GetService("HttpService")
local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local ChatPlatformBaseUrlModule = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)
local Default = require(AppChatNetworking.url.HttpRequest).default

return function(p1, Conversation_id, Content, Replies_to)
	-- upvalues: Default (copy), HttpService (copy), ChatPlatformBaseUrlModule (copy)
	return (p1 or Default)(`{ChatPlatformBaseUrlModule}/v1/send-messages`, "POST", {
		postBody = HttpService:JSONEncode({
			conversation_id = Conversation_id,
			messages = { { content = Content, replies_to = Replies_to } }
		})
	})
end