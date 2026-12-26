-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SignalsReactModule = require(script:FindFirstAncestor("ExpChatIntegration").Parent.SignalsReact)
local UseChatPlatformModule = require(script.Parent.useChatPlatform)

return function()
	-- upvalues: UseChatPlatformModule (copy), SignalsReactModule (copy)
	local GetChatWindowWidth = UseChatPlatformModule().getChatWindowWidth
	assert(GetChatWindowWidth, "useChatWindowWidth requires the chat-window width feature to be enabled")
	
	return SignalsReactModule.useSignalState(GetChatWindowWidth)
end