-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ChatPlatformBaseUrlModule = require(script:FindFirstAncestor("AppChatNetworking").url.CHAT_PLATFORM_BASE_URL)

return require(script.Parent.RoduxNetworking).POST(script.Name, function(Callback, Conversation_id, Message_id)
	-- upvalues: ChatPlatformBaseUrlModule (copy)
	return Callback(ChatPlatformBaseUrlModule):path("v1"):path("translate-user-message"):body({
		conversation_id = Conversation_id,
		message_id = Message_id
	})
end)