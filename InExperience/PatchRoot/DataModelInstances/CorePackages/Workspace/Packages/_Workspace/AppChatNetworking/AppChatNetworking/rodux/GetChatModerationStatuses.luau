-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ChatPlatformBaseUrlModule = require(script:FindFirstAncestor("AppChatNetworking").url.CHAT_PLATFORM_BASE_URL)

return (require(script.Parent.RoduxNetworking).POST(script.Name, function(Callback, p1)
	-- upvalues: ChatPlatformBaseUrlModule (copy)
	local BodyResult = Callback(ChatPlatformBaseUrlModule):path("v1"):path("get-chat-moderation-statuses"):body({ ids = p1 or {} })
	
	if p1 and #p1 > 0 then
		BodyResult = BodyResult:setStatusIds(p1)
	end
	return BodyResult
end))