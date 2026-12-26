-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local LuauPolyfillModule = require(AppChatNetworking.Parent.LuauPolyfill)
local ChatPlatformBaseUrlModule = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)
local _ = require(AppChatNetworking.responses.SharedTypes)

return require(script.Parent.RoduxNetworking).POST(script.Name, function(Callback, p1, p2, Name)
	-- upvalues: LuauPolyfillModule (copy), ChatPlatformBaseUrlModule (copy)
	return Callback(ChatPlatformBaseUrlModule):path("v1"):path("create-conversations"):body({
		conversations = {
			{
				type = p1,
				name = Name,
				participant_user_ids = LuauPolyfillModule.Array.map(p2, function(p3): number
					return (tonumber(p3))
				end)
			}
		}
	}):setStatusIds(p2)
end)