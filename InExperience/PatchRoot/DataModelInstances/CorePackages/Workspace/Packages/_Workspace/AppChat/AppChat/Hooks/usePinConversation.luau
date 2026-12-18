local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local UseLocalUserIdFunction = require(Parent.RobloxAppHooks).useLocalUserId
local GetOtherParticipantsModule = require(AppChat.Conversations.getOtherParticipants)
local GetChatWindowStoreModule = require(AppChat.Stores.GetChatWindowStore)
local GetConversationStoreModule = require(AppChat.Stores.GetConversationStore)
local GetChatEntryConfigStoreFunction = require(Parent.SocialCommon).Stores.GetChatEntryConfigStore

return function(p1)
	-- upvalues: UseLocalUserIdFunction (copy), SignalsReactModule (copy), GetChatEntryConfigStoreFunction (copy), ReactModule (copy), SignalsModule (copy), GetConversationStoreModule (copy), GetOtherParticipantsModule (copy), GetChatWindowStoreModule (copy)
	local UseLocalUserIdResult = UseLocalUserIdFunction()
	local UseSignalStateResult = SignalsReactModule.useSignalState(GetChatEntryConfigStoreFunction().getAllowMultiplePinnedChats)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), p1 (copy), GetConversationStoreModule (upval), GetOtherParticipantsModule (upval), UseLocalUserIdResult (copy)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: p1 (upval), GetConversationStoreModule (upval), GetOtherParticipantsModule (upval), UseLocalUserIdResult (upval)
			if p1 == nil then
				return nil
			else
				local Conversation = GetConversationStoreModule(false).getConversation(p1, p2)
				
				return if Conversation == nil or Conversation.type ~= "one_to_one" then nil else GetOtherParticipantsModule(Conversation, UseLocalUserIdResult)[1]
			end
		end)
	end, { p1, UseLocalUserIdResult })))
	local UseSignalStateResult2 = SignalsReactModule.useSignalState(GetChatWindowStoreModule().getWindows)
	local IsPinned = false
	
	for _, value in UseSignalStateResult2 do
		if value.userId == UseSignalStateResult1 then
			IsPinned = true
		end
	end
	return {
		canPin = UseSignalStateResult and UseSignalStateResult1 ~= nil,
		isPinned = IsPinned,
		onTogglePin = ReactModule.useCallback(function()
			-- upvalues: UseSignalStateResult1 (copy), GetChatWindowStoreModule (upval), IsPinned (ref)
			if UseSignalStateResult1 == nil then return end
			local ChatWindowStoreModule = GetChatWindowStoreModule()
			
			if IsPinned then
				ChatWindowStoreModule.close(UseSignalStateResult1)
				
				return
			else
				ChatWindowStoreModule.pin({ userId = UseSignalStateResult1, openedAt = os.clock() }, true)
			end
		end, { UseSignalStateResult1, IsPinned })
	}
end