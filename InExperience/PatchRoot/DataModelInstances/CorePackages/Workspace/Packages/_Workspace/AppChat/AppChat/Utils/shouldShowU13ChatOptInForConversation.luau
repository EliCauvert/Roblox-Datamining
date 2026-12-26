-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ConversationModule = require(AppChat.Models.Conversation)
local FFlagAppChatEnableU13ChatOptIn = require(Parent.SharedFlags).FFlagAppChatEnableU13ChatOptIn

return function(p1): boolean
	-- upvalues: FFlagAppChatEnableU13ChatOptIn (copy), ConversationModule (copy)
	return if FFlagAppChatEnableU13ChatOptIn and p1 then p1.userOptedIntoChatMessages == ConversationModule.UserOptedIntoChatMessagesStatus.NotOptedIn else false
end