-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ChatPlatformBaseUrlModule = require(script:FindFirstAncestor("AppChatNetworking").url.CHAT_PLATFORM_BASE_URL)

return require(script.Parent.RoduxNetworking).POST(script.Name, function(Callback, Conversation_id, Is_in_experience)
	-- upvalues: ChatPlatformBaseUrlModule (copy)
	return Callback(ChatPlatformBaseUrlModule):path("v2"):path("get-modal-sequence"):body({
		modal_sequence = "pending_state_modal",
		is_in_experience = Is_in_experience,
		conversation_id = Conversation_id
	})
end)