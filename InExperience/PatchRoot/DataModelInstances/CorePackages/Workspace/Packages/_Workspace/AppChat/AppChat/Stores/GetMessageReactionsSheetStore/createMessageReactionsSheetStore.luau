-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local SignalsModule = require(script:FindFirstAncestor("AppChat").Parent.Signals)

return function()
	-- upvalues: SignalsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	
	return {
		getOpenSheet = Signal,
		openSheet = function(ConversationId, MessageId)
			-- upvalues: Signal2 (copy)
			Signal2({ conversationId = ConversationId, messageId = MessageId })
		end,
		closeSheet = function()
			-- upvalues: Signal2 (copy)
			Signal2(nil)
		end
	}
end