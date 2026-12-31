local AppChat = script:FindFirstAncestor("AppChat")
local UseSelectorFunction = require(AppChat.Parent.RoactUtils).Hooks.RoactRodux.useSelector
local GetDeepValueModule = require(AppChat.Utils.getDeepValue)
local FFlagAppChatUseSignalsForConversationsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForConversations)
local UseConversationSelectorModule = if FFlagAppChatUseSignalsForConversationsModule then require(script.Parent.useConversationSelector) else nil

local function selectConversation(p1)
	return p1
end

return function(p1)
	-- upvalues: FFlagAppChatUseSignalsForConversationsModule (copy), UseSelectorFunction (copy), GetDeepValueModule (copy), UseConversationSelectorModule (copy), selectConversation (copy)
	return if FFlagAppChatUseSignalsForConversationsModule then UseConversationSelectorModule(p1, selectConversation) else UseSelectorFunction(function(p2)
		-- upvalues: GetDeepValueModule (upval), p1 (copy)
		return GetDeepValueModule(p2, `ChatAppReducer.Conversations.{p1}`)
	end)
end