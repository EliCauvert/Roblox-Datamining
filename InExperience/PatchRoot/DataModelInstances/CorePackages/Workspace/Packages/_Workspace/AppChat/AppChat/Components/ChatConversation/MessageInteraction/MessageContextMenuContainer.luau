local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local _ = require(AppChat.types)
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local MessageContextMenuModule = require(script.Parent.MessageContextMenu)
local UseLocalUserIdFunction = require(Parent.RobloxAppHooks).useLocalUserId
local UseGetConversationFromIdModule = require(AppChat.Hooks.useGetConversationFromId)
local ToLegacyMessageFunction = require(AppChat.Hooks.useMessageItemList).toLegacyMessage
local _ = require(AppChat.MessageData.Types)
local GetConversationMessageViewModelStoreModule = require(AppChat.Stores.GetConversationMessageViewModelStore)
local FFlagAppChatUseSignalsForConversationsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForConversations)
local config = { messageId = "", conversationId = "", inputBoxRef = nil }

function MessageContextMenuContainer(p1)
	-- upvalues: CryoModule (copy), config (copy), FFlagAppChatUseSignalsForConversationsModule (copy), GetConversationMessageViewModelStoreModule (copy), ReactModule (copy), SignalsModule (copy), UseSignalStateFunction (copy), ToLegacyMessageFunction (copy), UseGetConversationFromIdModule (copy), UseLocalUserIdFunction (copy), MessageContextMenuModule (copy)
	local UnionResult = CryoModule.Dictionary.union(config, p1)
	local GetResult = nil
	
	if FFlagAppChatUseSignalsForConversationsModule then
		local ConversationMessageStore = GetConversationMessageViewModelStoreModule(false).conversationMessageStore
		local UseMemoResult = ReactModule.useMemo(function()
			-- upvalues: SignalsModule (upval), UnionResult (copy), ConversationMessageStore (copy)
			return SignalsModule.createComputed(function(p2)
				-- upvalues: UnionResult (upval), ConversationMessageStore (upval)
				return if UnionResult.messageId == "" then nil else ConversationMessageStore.getMessage(UnionResult.messageId, p2)
			end)
		end, { ConversationMessageStore, UnionResult.messageId })
		UseSignalStateFunction(UseMemoResult)
		local UseMemoResultResult = UseMemoResult(false)
		GetResult = ReactModule.useMemo(function()
			-- upvalues: UseMemoResultResult (copy), ToLegacyMessageFunction (upval), CryoModule (upval), UnionResult (copy)
			if UseMemoResultResult == nil then
				return nil
			else
				local LegacyMessage = ToLegacyMessageFunction(UseMemoResultResult)
				
				return if LegacyMessage.conversationId == nil then CryoModule.Dictionary.join(LegacyMessage, { conversationId = UnionResult.conversationId }) else LegacyMessage
			end
		end, { UseMemoResultResult, UnionResult.conversationId })
	else
		local UseGetConversationFromIdModuleResult = UseGetConversationFromIdModule(UnionResult.conversationId)
		
		if UseGetConversationFromIdModuleResult and UseGetConversationFromIdModuleResult.messages then
			GetResult = UseGetConversationFromIdModuleResult.messages:Get(UnionResult.messageId)
		end
	end
	local UseLocalUserIdResult = UseLocalUserIdFunction()
	
	return if GetResult then ReactModule.createElement(MessageContextMenuModule, CryoModule.Dictionary.union(UnionResult, {
		message = GetResult,
		userOwnsMessage = GetResult.senderTargetId == UseLocalUserIdResult
	})) else nil
end

return ReactModule.memo(MessageContextMenuContainer)