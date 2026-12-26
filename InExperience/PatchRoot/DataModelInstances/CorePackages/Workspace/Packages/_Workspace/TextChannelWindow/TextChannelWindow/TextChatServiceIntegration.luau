-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local MessageModule = require(script.Parent.Message)

return {
	mapTextChatMessage = function(p1, p2)
		-- upvalues: MessageModule (copy)
		if p1.TextSource then
			return MessageModule.createUserMessageFromTextChatMessage(p1, p2)
		else
			return MessageModule.createSystemMessageFromTextChatMessage(p1)
		end
	end,
	mapSendingMessage = function(p1, p2)
		-- upvalues: MessageModule (copy)
		return MessageModule.createUserMessageFromTextChatMessage(p1, p2)
	end,
	applyMessage = function(Tbl, p1)
		for i, Value in Tbl do
			if Value.messageId == p1.messageId then
				local Copy = table.clone(Tbl)
				
				if p1.content == "" then
					table.remove(Copy, i)
					
					return Copy
				else
					Copy[i] = p1
					
					return Copy
				end
			end
		end
		if p1.content == "" then
			return Tbl
		else
			local Copy = table.clone(Tbl)
			table.insert(Copy, p1)
			
			return Copy
		end
	end
}