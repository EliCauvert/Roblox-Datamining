-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local _ = require(AppChat.Stores.GetChatModerationStatusDataHydration)
local _ = require(AppChat.Utils.serializeChatTimeoutRange)

return function(p1)
	return if p1 == nil or p1.status ~= "active" then nil else {
		endTimestamp = p1.endTimestamp,
		decisionEventId = p1.decisionEventId,
		duration = p1.duration,
		requiresAcknowledgement = p1.requiresAcknowledgement
	}
end