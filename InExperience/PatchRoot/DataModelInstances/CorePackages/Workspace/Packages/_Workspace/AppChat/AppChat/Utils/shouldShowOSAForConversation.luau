-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ConversationModule = require(script:FindFirstAncestor("AppChat").Models.Conversation)

return function(p1): boolean
	-- upvalues: ConversationModule (copy)
	return if p1 then p1.conversationType == ConversationModule.Type.MULTI_USER_CONVERSATION and p1.osaAcknowledgementStatus == ConversationModule.OsaAcknowledgementStatus.Unacknowledged else false
end