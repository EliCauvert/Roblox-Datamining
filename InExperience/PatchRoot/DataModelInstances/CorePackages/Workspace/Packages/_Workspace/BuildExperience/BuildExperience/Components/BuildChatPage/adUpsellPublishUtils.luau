-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local ChatTypesModule = require(script:FindFirstAncestor("BuildExperience").Chat.chatTypes)

return {
	getMessageKey = function(p1)
		-- upvalues: ChatTypesModule (copy)
		if p1.kind == "assistant_turn" then
			local AssistantTurnAnchorKey = ChatTypesModule.makeAssistantTurnAnchorKey(p1.sessionId, p1.endSequenceId)
			
			if AssistantTurnAnchorKey ~= nil then
				return AssistantTurnAnchorKey
			elseif p1.turnKey ~= nil then
				return `turn:{p1.turnKey}`
			end
		end
		return if p1.id == nil then nil else `message:{p1.id}`
	end,
	getMessageIndexByKey = function(List)
		-- upvalues: ChatTypesModule (copy)
		local T = {}
		
		for i, Value in List do
			local MessageName = nil
			if Value.kind == "assistant_turn" then
				local AssistantTurnAnchorKey = ChatTypesModule.makeAssistantTurnAnchorKey(Value.sessionId, Value.endSequenceId)
				
				if AssistantTurnAnchorKey ~= nil then
					MessageName = AssistantTurnAnchorKey
				else
					if Value.turnKey ~= nil then
						MessageName = `turn:{Value.turnKey}`
					end
				end
				if MessageName ~= nil then
					T[MessageName] = i
				end
				continue
			end
			MessageName = if Value.id == nil then nil else `message:{Value.id}`
			if MessageName ~= nil then
				T[MessageName] = i
			end
		end
		return T
	end,
	getLastMessageKey = function(p1)
		-- upvalues: ChatTypesModule (copy)
		local MessageName = nil
		for i = #p1, 1, -1 do
			local v1 = p1[i]
			
			if if v1.kind == "assistant_turn" then not v1.isDone or v1.isOptimisticallyCancelled == true else v1.id ~= nil and string.sub(v1.id, -#ChatTypesModule.PENDING_USER_MESSAGE_ID_SUFFIX) == ChatTypesModule.PENDING_USER_MESSAGE_ID_SUFFIX then
				MessageName = nil
			else
				local Flag = false
				
				if v1.kind == "assistant_turn" then
					local AssistantTurnAnchorKey = ChatTypesModule.makeAssistantTurnAnchorKey(v1.sessionId, v1.endSequenceId)
					
					if AssistantTurnAnchorKey == nil then
						if v1.turnKey == nil then
							Flag = true
						else
							MessageName = `turn:{v1.turnKey}`
						end
					else
						MessageName = AssistantTurnAnchorKey
					end
				else
					Flag = true
				end
				if Flag then
					MessageName = if v1.id == nil then nil else `message:{v1.id}`
				end
			end
			if MessageName ~= nil then
				return MessageName
			end
		end
		return nil
	end
}