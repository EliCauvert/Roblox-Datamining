-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ChatPlatformBaseUrlModule = require(script:FindFirstAncestor("AppChatNetworking").url.CHAT_PLATFORM_BASE_URL)

return require(script.Parent.RoduxNetworking).POST(script.Name, function(Callback, p1)
	-- upvalues: ChatPlatformBaseUrlModule (copy)
	return Callback(ChatPlatformBaseUrlModule):path("v2"):path("get-modal-sequence"):body({
		is_in_experience = p1.isInExperience,
		modal_sequence = p1.modalSequence,
		conversation_id = p1.conversationId,
		friend_id = p1.friendId
	})
end)