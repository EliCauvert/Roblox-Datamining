-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local LuauPolyfillModule = require(AppChatNetworking.Parent.LuauPolyfill)
local ChatPlatformBaseUrlModule = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)

return require(script.Parent.RoduxNetworking).POST(script.Name, function(Callback, Source_conversation_id, p1)
	-- upvalues: LuauPolyfillModule (copy), ChatPlatformBaseUrlModule (copy)
	return Callback(ChatPlatformBaseUrlModule):path("v1"):path("expand-to-group-conversation"):body({
		source_conversation_id = Source_conversation_id,
		participant_user_ids = LuauPolyfillModule.Array.map(p1, function(p2): number
			return (tonumber(p2))
		end)
	}):setStatusIds({ Source_conversation_id })
end)