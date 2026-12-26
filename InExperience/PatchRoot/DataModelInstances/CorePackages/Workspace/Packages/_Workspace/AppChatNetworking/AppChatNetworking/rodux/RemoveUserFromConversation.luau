-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ChatPlatformBaseUrlModule = require(script:FindFirstAncestor("AppChatNetworking").url.CHAT_PLATFORM_BASE_URL)

return require(script.Parent.RoduxNetworking).POST(script.Name, function(Callback, Conversation_id, p1)
	-- upvalues: ChatPlatformBaseUrlModule (copy)
	local Number: number? = tonumber(p1)
	assert(Number, "Invalid removingUserId provided. Could not be converted to a number.")
	
	return Callback(ChatPlatformBaseUrlModule):path("v1"):path("remove-users"):body({ conversation_id = Conversation_id, user_ids = { Number } })
end)