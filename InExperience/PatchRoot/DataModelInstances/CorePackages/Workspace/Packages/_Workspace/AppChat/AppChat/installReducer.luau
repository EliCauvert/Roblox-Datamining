-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local RoduxModule = require(AppChat.Parent.Rodux)
local FFlagAppChatUseSignalsForChatSettingsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForChatSettings)
local FFlagAppChatUseSignalsForModalsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForModals)

return function()
	-- upvalues: RoduxModule (copy), FFlagAppChatUseSignalsForChatSettingsModule (copy), AppChat (copy), FFlagAppChatUseSignalsForModalsModule (copy)
	return RoduxModule.combineReducers({
		ChatSettings = if FFlagAppChatUseSignalsForChatSettingsModule then nil else require(AppChat.installReducer.ChatSettings),
		Conversations = require(AppChat.installReducer.Conversations),
		ConversationsAsync = require(AppChat.installReducer.ConversationsAsync),
		Friends = require(script.Friends),
		Modals = if FFlagAppChatUseSignalsForModalsModule then nil else require(script.Modals),
		ParticipantMetadata = require(script.ParticipantMetadata),
		networkStatus = require(AppChat.Http.RoduxNetworking).installReducer()
	})
end