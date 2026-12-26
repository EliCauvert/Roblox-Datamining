-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local _ = require(AppChat.AppChatData.Types)
local GetMessageSentUnixSecondsModule = require(AppChat.Utils.getMessageSentUnixSeconds)

return function(List, p1, p2): boolean
	-- upvalues: GetMessageSentUnixSecondsModule (copy)
	for _, Value in List do
		local MessageSentUnixSecondsModule = GetMessageSentUnixSecondsModule(Value)
		local SenderUserId = Value.sender_user_id or Value.senderTargetId
		
		if MessageSentUnixSecondsModule ~= nil and p1 < MessageSentUnixSecondsModule and SenderUserId ~= nil and tostring(SenderUserId) ~= p2 and Value.is_badgeable == true then
			return true
		end
	end
	return false
end