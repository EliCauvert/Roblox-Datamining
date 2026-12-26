-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local _ = require(AppChat.AppChatData.Types)
local GetMessageSentDateTimeModule = require(AppChat.Utils.getMessageSentDateTime)
local GetUnixTimestampSecondsModule = require(AppChat.Utils.getUnixTimestampSeconds)
local IsMessagePreviewableModule = require(AppChat.Utils.isMessagePreviewable)

return function(List, p1)
	-- upvalues: IsMessagePreviewableModule (copy), GetMessageSentDateTimeModule (copy), GetUnixTimestampSecondsModule (copy)
	local v1 = nil
	local v2 = p1
	
	for _, Value in List do
		if Value ~= nil and IsMessagePreviewableModule(Value) then
			local MessageSentDateTimeModule = GetMessageSentDateTimeModule(Value)
			local UnixTimestampSecondsModule = GetUnixTimestampSecondsModule(MessageSentDateTimeModule)
			
			if UnixTimestampSecondsModule ~= nil and v2 < UnixTimestampSecondsModule then
				v2 = UnixTimestampSecondsModule
				v1 = {
					messageId = Value.id,
					sentDateTime = MessageSentDateTimeModule,
					sentUnixSeconds = UnixTimestampSecondsModule
				}
			end
		end
	end
	return v1
end