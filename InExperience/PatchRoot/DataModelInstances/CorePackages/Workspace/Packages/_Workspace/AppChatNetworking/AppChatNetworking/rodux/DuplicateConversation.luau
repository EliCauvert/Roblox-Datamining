-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local ChatPlatformBaseUrlModule = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)
local _ = require(AppChatNetworking.responses.SharedTypes)

return require(script.Parent.RoduxNetworking).POST(script.Name, function(Callback, Conversation_to_duplicate, Moderation_type)
	-- upvalues: ChatPlatformBaseUrlModule (copy)
	return Callback(ChatPlatformBaseUrlModule):path("v1"):path("create-conversations"):body({
		conversations = {
			{
				type = "group",
				conversation_to_duplicate = Conversation_to_duplicate,
				moderation_type = Moderation_type,
				participant_user_ids = {}
			}
		}
	}):setStatusIds({ Conversation_to_duplicate })
end)