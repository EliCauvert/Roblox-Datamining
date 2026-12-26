-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local _ = require(AppChat.AppChatData.Types)
local GetMessageSentDateTimeModule = require(AppChat.Utils.getMessageSentDateTime)
local GetUnixTimestampMillisModule = require(AppChat.Utils.getUnixTimestampMillis)
local IsMessagePreviewableModule = require(AppChat.Utils.isMessagePreviewable)

return function(List, p1): boolean
	-- upvalues: IsMessagePreviewableModule (copy), GetUnixTimestampMillisModule (copy), GetMessageSentDateTimeModule (copy)
	for _, Value in List do
		if Value ~= nil and IsMessagePreviewableModule(Value) and p1 < (GetUnixTimestampMillisModule(GetMessageSentDateTimeModule(Value)) or 0) then
			return true
		end
	end
	return false
end