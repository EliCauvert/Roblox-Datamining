-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local UseGetOneToOneFriendIdFromConversationIdModule = require(AppChat.Hooks.useGetOneToOneFriendIdFromConversationId)
local UseGetConversationFromIdModule = require(AppChat.Hooks.useGetConversationFromId)
local AppChatNetworkingModule = require(Parent.AppChatNetworking)

return function(p1)
	-- upvalues: UseDispatchFunction (copy), UseGetConversationFromIdModule (copy), UseGetOneToOneFriendIdFromConversationIdModule (copy), AppChatNetworkingModule (copy)
	local UseDispatchResult = UseDispatchFunction()
	local UseGetConversationFromIdModuleResult = UseGetConversationFromIdModule(p1)
	local UseGetOneToOneFriendIdFromConversationIdModuleResult = UseGetOneToOneFriendIdFromConversationIdModule(p1)
	
	return function(p2, p3, p4, p5)
		-- upvalues: UseGetConversationFromIdModuleResult (copy), UseGetOneToOneFriendIdFromConversationIdModuleResult (copy), UseDispatchResult (copy), AppChatNetworkingModule (upval), p1 (copy)
		if UseGetConversationFromIdModuleResult and UseGetConversationFromIdModuleResult.source == "friends" and UseGetOneToOneFriendIdFromConversationIdModuleResult then
			return UseDispatchResult(AppChatNetworkingModule.rodux.RecordModalSequenceResponse.API(p2, p3, p4, p5, nil, UseGetOneToOneFriendIdFromConversationIdModuleResult))
		else
			return UseDispatchResult(AppChatNetworkingModule.rodux.RecordModalSequenceResponse.API(p2, p3, p4, p5, p1))
		end
	end
end