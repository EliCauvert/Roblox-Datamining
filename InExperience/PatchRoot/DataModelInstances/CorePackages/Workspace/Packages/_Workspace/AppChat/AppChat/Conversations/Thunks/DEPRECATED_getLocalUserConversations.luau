-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local NetworkingChatModule = require(AppChat.Http.NetworkingChat)
local PromiseModule = require(Parent.Promise)
local RoduxNetworkingModule = require(AppChat.Http.RoduxNetworking)
local ProcessConversationsModule = require(script.Parent.processConversations)

return function(p1, p2)
	-- upvalues: NetworkingChatModule (copy), RoduxNetworkingModule (copy), PromiseModule (copy), ProcessConversationsModule (copy)
	return function(p3)
		-- upvalues: NetworkingChatModule (upval), p1 (copy), RoduxNetworkingModule (upval), PromiseModule (upval), p2 (copy), ProcessConversationsModule (upval)
		if NetworkingChatModule.GetUserConversations.getStatus(p3:getState(), p1) == RoduxNetworkingModule.Enum.NetworkStatus.Fetching then
			return PromiseModule.resolve()
		else
			return p3:dispatch(NetworkingChatModule.GetUserConversations.API(p1, p2)):andThen(function(Result)
				-- upvalues: p3 (copy), ProcessConversationsModule (upval)
				p3:dispatch(ProcessConversationsModule(Result.responseBody))
			end):catch(function(Err)
				warn("NetworkingChat failure in DEPRECATED_getLocalUserConversations, Status: " .. tostring(Err))
			end)
		end
	end
end