-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local HttpService = game:GetService("HttpService")
local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local ChatPlatformBaseUrlModule = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)
local Default = require(AppChatNetworking.url.HttpRequest).default
local _ = require(AppChatNetworking.responses.SharedTypes)

return function(p1, p2)
	-- upvalues: Default (copy), HttpService (copy), ChatPlatformBaseUrlModule (copy)
	return (p1 or Default)(`{ChatPlatformBaseUrlModule}/v1/record-modal-sequence-response`, "POST", {
		maxRetryCount = 0,
		postBody = HttpService:JSONEncode({
			action_type = p2.actionType,
			modal_sequence = p2.modalSequence,
			modal_id = p2.modalId,
			modal_variant = p2.modalVariant,
			conversation_id = p2.conversationId,
			friend_id = p2.friendId
		})
	})
end