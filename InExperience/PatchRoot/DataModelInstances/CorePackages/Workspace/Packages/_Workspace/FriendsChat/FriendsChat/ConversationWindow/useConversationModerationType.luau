-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local ConversationChannelsModule = require(Parent.AppChat.ConversationChannels)
local ExpChatConversationListAdapterModule = require(script.Parent.Parent.ConversationList.ExpChatConversationListAdapter)

local function toConversationModerationType(ModerationType) --[[ Line: 29 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ConversationChannelsModule (copy)
	return if ModerationType == ConversationChannelsModule.ModerationType.TrustedComms or ModerationType == ConversationChannelsModule.ModerationType.Moderated or ModerationType == ConversationChannelsModule.ModerationType.Invalid or ModerationType == ConversationChannelsModule.ModerationType.UnknownType then ModerationType else nil
end

return function(p1)
	-- upvalues: ExpChatConversationListAdapterModule (copy), ReactModule (copy), SignalsModule (copy), ConversationChannelsModule (copy), SignalsReactModule (copy), toConversationModerationType (copy)
	local ConversationId = p1.conversationId
	local HasConversationId = p1.hasConversationId
	local ConversationStore = ExpChatConversationListAdapterModule.getConversationStore()
	
	return (SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), HasConversationId (copy), ConversationStore (copy), ConversationId (copy), ConversationChannelsModule (upval), toConversationModerationType (upval)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: HasConversationId (upval), ConversationStore (upval), ConversationId (upval), ConversationChannelsModule (upval), toConversationModerationType (upval)
			if not HasConversationId then
				return nil
			end
			local Conversation = ConversationStore.getConversation(ConversationId, p2)
			
			if Conversation == nil then
				return nil
			else
				local ModerationType = Conversation.moderationType
				
				return toConversationModerationType(ModerationType)
			end
		end)
	end, { ConversationStore, ConversationId, HasConversationId }))))
end