local SignalsReactModule = require(script:FindFirstAncestor("ExpChatIntegration").Parent.SignalsReact)
local UseChatPlatformModule = require(script.Parent.useChatPlatform)

return function()
	-- upvalues: UseChatPlatformModule (copy), SignalsReactModule (copy)
	local GetChatWindowWidth = UseChatPlatformModule().getChatWindowWidth
	assert(GetChatWindowWidth, "useChatWindowWidth requires the chat-window width feature to be enabled")
	
	return SignalsReactModule.useSignalState(GetChatWindowWidth)
end