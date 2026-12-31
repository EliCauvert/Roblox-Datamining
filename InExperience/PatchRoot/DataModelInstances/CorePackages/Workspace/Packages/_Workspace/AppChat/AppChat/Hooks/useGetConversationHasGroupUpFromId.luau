local AppChat = script:FindFirstAncestor("AppChat")
local UseSelectorFunction = require(AppChat.Parent.RoactUtils).Hooks.RoactRodux.useSelector
local GetDeepValueModule = require(AppChat.Utils.getDeepValue)
local FFlagAppChatUseSignalsForConversationsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForConversations)
local UseConversationSelectorModule = if FFlagAppChatUseSignalsForConversationsModule then require(script.Parent.useConversationSelector) else nil

local function selectHasGroupUp(p1)
	return if p1 then p1.hasGroupUp else nil
end

return function(p1)
	-- upvalues: FFlagAppChatUseSignalsForConversationsModule (copy), UseConversationSelectorModule (copy), selectHasGroupUp (copy), UseSelectorFunction (copy), GetDeepValueModule (copy)
	return if FFlagAppChatUseSignalsForConversationsModule then UseConversationSelectorModule(p1, selectHasGroupUp) else UseSelectorFunction(function(p2)
		-- upvalues: GetDeepValueModule (upval), p1 (copy)
		return GetDeepValueModule(p2, `ChatAppReducer.Conversations.{p1}.hasGroupUp`)
	end)
end