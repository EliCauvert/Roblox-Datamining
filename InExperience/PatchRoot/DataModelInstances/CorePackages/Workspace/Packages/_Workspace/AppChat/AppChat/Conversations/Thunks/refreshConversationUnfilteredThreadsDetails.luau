local AppChat = script:FindFirstAncestor("AppChat")
local NewResult = require(AppChat.Logger):new(script.Name)
local GetDeepValue2Module = require(AppChat.Utils.getDeepValue2)
local AppChatNetworkingModule = require(AppChat.Parent.AppChatNetworking)
local _ = require(AppChat.Models.ConversationChannels)
local GetOtherParticipantsModule = require(AppChat.Conversations.getOtherParticipants)
local SeedConversationTopModalFromRequestModule = require(AppChat.Sdui.seedConversationTopModalFromRequest)
local FFlagAppChatUseSignalsForConversationsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForConversations)
local GetConversationStoreModule = if FFlagAppChatUseSignalsForConversationsModule then require(AppChat.Stores.GetConversationStore) else nil

return function(p1, IsInExperience)
	-- upvalues: FFlagAppChatUseSignalsForConversationsModule (copy), GetConversationStoreModule (copy), GetDeepValue2Module (copy), NewResult (copy), GetOtherParticipantsModule (copy), AppChatNetworkingModule (copy), SeedConversationTopModalFromRequestModule (copy)
	return function(p2)
		-- upvalues: FFlagAppChatUseSignalsForConversationsModule (upval), GetConversationStoreModule (upval), p1 (copy), GetDeepValue2Module (upval), NewResult (upval), GetOtherParticipantsModule (upval), AppChatNetworkingModule (upval), IsInExperience (copy), SeedConversationTopModalFromRequestModule (upval)
		local State = p2:getState()
		local Conversation = if FFlagAppChatUseSignalsForConversationsModule then GetConversationStoreModule(false).getConversation(p1, false) else GetDeepValue2Module(State, `ChatAppReducer.Conversations.{p1}`)
		
		if not Conversation then
			NewResult:warning(`refreshConversationUnfilteredThreadsDetails: Conversation {p1} not found`)
			
			return
		end
		local v1 = p1
		local LocalUserId = State.LocalUserId
		
		if Conversation.source == "friends" then
			local OtherParticipantsModule = GetOtherParticipantsModule(Conversation, LocalUserId)
			
			if #OtherParticipantsModule ~= 1 then
				NewResult:warning(`refreshConversationUnfilteredThreadsDetails: Friends Conversation {p1} has invalid number of participants {#OtherParticipantsModule}`)
				
				return
			end
			v1 = OtherParticipantsModule[1]
		end
		if Conversation.source == "channels" or Conversation.source == "friends" then
			SeedConversationTopModalFromRequestModule(p2:dispatch(AppChatNetworkingModule.rodux.GetModalSequence.API({
				modalSequence = AppChatNetworkingModule.Constants.ModalSequence.ConversationTopModal,
				isInExperience = IsInExperience,
				conversationId = if Conversation.source == "channels" then v1 else nil,
				friendId = if Conversation.source == "friends" then v1 else nil
			})), p1):catch(function(Err)
				-- upvalues: NewResult (upval)
				NewResult:warning(`refreshConversationUnfilteredThreadsDetails: Error in GetModalSequence -> conversationTopModal request. Error: {tostring(Err)}`)
			end)
			p2:dispatch(AppChatNetworkingModule.rodux.GetModalSequence.API({
				modalSequence = AppChatNetworkingModule.Constants.ModalSequence.ConversationOverlay,
				isInExperience = IsInExperience,
				conversationId = if Conversation.source == "channels" then v1 else nil,
				friendId = if Conversation.source == "friends" then v1 else nil
			})):catch(function(Err)
				-- upvalues: NewResult (upval)
				NewResult:warning(`refreshConversationUnfilteredThreadsDetails: Error in GetModalSequence -> conversationOverlay request. Error: {tostring(Err)}`)
			end)
			
			return
		else
			NewResult:warning(`refreshConversationUnfilteredThreadsDetails: Conversation {p1} has invalid source {Conversation.source}`)
		end
	end
end