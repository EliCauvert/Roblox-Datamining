-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local AppChatNetworkingModule = require(AppChat.Parent.AppChatNetworking)
local GetUnreadMessageCountStoreModule = require(AppChat.Stores.GetUnreadMessageCountStore)
local Methods = {
	[AppChatNetworkingModule.rodux.GetConversationMetadata.Succeeded.name] = function(p1)
		-- upvalues: GetUnreadMessageCountStoreModule (copy)
		GetUnreadMessageCountStoreModule(false).receivedConversationMetadata(p1.responseBody)
	end
}

return function(Callback, _)
	-- upvalues: Methods (copy)
	return function(p1)
		-- upvalues: Callback (copy), Methods (upval)
		local CallbackResult = Callback(p1)
		local Method: (any) -> () = Methods[p1.type]
		
		if Method then
			Method(p1)
		end
		return CallbackResult
	end
end