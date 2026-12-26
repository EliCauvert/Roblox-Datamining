-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local CryoModule = require(Parent.Cryo)

return require(Parent.Rodux).createReducer({}, {
	[require(Parent.AppChatNetworking).rodux.GetConversationsParticipantsMetadata.Succeeded.name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		for i, Value in p2.responseBody.conversation_participants_metadata do
			local T = {}
			
			for i1, Value1 in Value.participants_metadata do
				T[i1] = {
					isPending = Value1.is_pending,
					isBlocked = Value1.is_blocked,
					isInviter = Value1.is_inviter,
					isInvited = Value1.is_invited
				}
			end
			p1 = CryoModule.Dictionary.join(p1, { [i] = T })
		end
		return p1
	end,
	[require(AppChat.Conversations.Actions.RemovedConversation).name] = function(p3, p4)
		-- upvalues: CryoModule (copy)
		local ConversationId = p4.conversationId
		
		if ConversationId then
			return CryoModule.Dictionary.join(p3, { [ConversationId] = CryoModule.None })
		else
			return p3
		end
	end
})