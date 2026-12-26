-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworkingModule = require(Parent.AppChatNetworking)
local RoduxModule = require(Parent.Rodux)
local NetworkingChatModule = require(AppChat.Http.NetworkingChat)
local Immutable = require(Parent.AppCommonLib).Immutable

return RoduxModule.createReducer({}, {
	[NetworkingChatModule.GetUserConversations.Succeeded.name] = function(p1, p2)
		-- upvalues: Immutable (copy)
		if #p2.responseBody < p2.queryArgs.pageSize then
			return Immutable.JoinDictionaries(p1, { oldestConversationIsFetched = true })
		else
			return p1
		end
	end,
	[AppChatNetworkingModule.rodux.GetUserConversations.Succeeded.name] = function(p1, p2)
		-- upvalues: Immutable (copy)
		local NextCursor = p2.responseBody.next_cursor
		
		if NextCursor == nil or NextCursor == "" then
			return Immutable.JoinDictionaries(p1, { oldestConversationIsFetched = true })
		else
			return p1
		end
	end
})