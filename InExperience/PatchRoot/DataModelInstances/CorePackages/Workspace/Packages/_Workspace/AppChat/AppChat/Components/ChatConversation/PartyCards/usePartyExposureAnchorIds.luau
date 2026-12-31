local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local PartyStatesInChat = require(Parent.Squads).PartyStatesInChat
local GetConversationMessageViewModelStoreModule = require(AppChat.Stores.GetConversationMessageViewModelStore)
local PartyMessageVisibilityModule = require(script.Parent.partyMessageVisibility)

local function isSameIdSet(List, List1): boolean
	for i in List do
		if not List1[i] then
			return false
		end
	end
	for i1 in List1 do
		if not List[i1] then
			return false
		end
	end
	return true
end

return function(p1)
	-- upvalues: ReactModule (copy), GetConversationMessageViewModelStoreModule (copy), SignalsModule (copy), PartyMessageVisibilityModule (copy), PartyStatesInChat (copy), isSameIdSet (copy), SignalsReactModule (copy)
	return SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: GetConversationMessageViewModelStoreModule (upval), SignalsModule (upval), PartyMessageVisibilityModule (upval), p1 (copy), PartyStatesInChat (upval), isSameIdSet (upval)
		local ConversationMessageViewModelStoreModule = GetConversationMessageViewModelStoreModule(false)
		local ConversationMessageStore = ConversationMessageViewModelStoreModule.conversationMessageStore
		local ConversationMessageListStore = ConversationMessageViewModelStoreModule.conversationMessageListStore
		
		return SignalsModule.createComputed(function(p2)
			-- upvalues: PartyMessageVisibilityModule (upval), ConversationMessageListStore (copy), p1 (upval), ConversationMessageStore (copy), PartyStatesInChat (upval)
			return PartyMessageVisibilityModule.getExposureAnchorIds(ConversationMessageListStore.getOrderedIds(p1, p2), ConversationMessageStore.messages(p2), PartyStatesInChat.FFlagPartyStatesInChat)
		end, isSameIdSet)
	end, { p1 })))
end