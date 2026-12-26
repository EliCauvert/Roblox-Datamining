-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local SendMessageErrorModule = require(script:FindFirstAncestor("FriendsChat").Parent.AppChat.SendMessageError)

return function(p1, RecipientIds)
	-- upvalues: SendMessageErrorModule (copy)
	local Data = {
		messageSentResult = SendMessageErrorModule.OtherFailure,
		recipientIds = RecipientIds
	}
	
	if p1 == nil then
		Data.messageSentResult = SendMessageErrorModule.NoResponse
		
		return Data
	elseif (p1.StatusCode or p1.responseCode) == 409 then
		Data.messageSentResult = SendMessageErrorModule.Conflict
		
		return Data
	elseif p1.responseBody == nil then
		Data.messageSentResult = SendMessageErrorModule.NoResponseBody
		
		return Data
	else
		local Messages = p1.responseBody.messages
		
		if Messages == nil or #Messages == 0 then
			Data.messageSentResult = SendMessageErrorModule.NoMessages
			
			return Data
		end
		local Message = Messages[1]
		
		if Message.status == nil then
			Data.messageSentResult = SendMessageErrorModule.NoMessageStatus
			
			return Data
		else
			Data.messageSentResult = Message.status
			Data.messageId = Message.id
			
			return Data
		end
	end
end