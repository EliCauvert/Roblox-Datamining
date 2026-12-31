local AppChat = script:FindFirstAncestor("AppChat")
local RoduxModule = require(AppChat.Parent.Rodux)
local FFlagAppChatUseSignalsForChatSettingsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForChatSettings)
local FFlagAppChatUseSignalsForConversationsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForConversations)
local FFlagAppChatUseSignalsForConversationsAsyncModule = require(AppChat.Flags.FFlagAppChatUseSignalsForConversationsAsync)
local FFlagAppChatUseSignalsForModalsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForModals)
local FFlagAppChatUseSignalsForParticipantMetadataModule = require(AppChat.Flags.FFlagAppChatUseSignalsForParticipantMetadata)

return function()
	-- upvalues: RoduxModule (copy), FFlagAppChatUseSignalsForChatSettingsModule (copy), AppChat (copy), FFlagAppChatUseSignalsForConversationsModule (copy), FFlagAppChatUseSignalsForConversationsAsyncModule (copy), FFlagAppChatUseSignalsForModalsModule (copy), FFlagAppChatUseSignalsForParticipantMetadataModule (copy)
	return RoduxModule.combineReducers({
		ChatSettings = if FFlagAppChatUseSignalsForChatSettingsModule then nil else require(AppChat.installReducer.ChatSettings),
		Conversations = if FFlagAppChatUseSignalsForConversationsModule then nil else require(AppChat.installReducer.Conversations),
		ConversationsAsync = if FFlagAppChatUseSignalsForConversationsAsyncModule then nil else require(AppChat.installReducer.ConversationsAsync),
		Friends = require(script.Friends),
		Modals = if FFlagAppChatUseSignalsForModalsModule then nil else require(script.Modals),
		ParticipantMetadata = if FFlagAppChatUseSignalsForParticipantMetadataModule then nil else require(script.ParticipantMetadata),
		networkStatus = require(AppChat.Http.RoduxNetworking).installReducer()
	})
end