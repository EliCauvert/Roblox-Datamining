-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local AcpProtocolModule = require(script.Parent.Parent.Acp.AcpProtocol)
local _ = require(script.Parent.Parent.createTurnHandle)
local _ = require(script.Parent.Parent.types)
local Set = {
	agent_message = true,
	agent_message_chunk = true,
	tool_call_update = true,
	tool_call_content_chunk = true,
	state_change = true
}

local function getHistorySequenceId(Update) --[[ Line: 18 | Recovered 1 call inlined by the compiler ]]
	local SequenceId = Update.sequenceId
	
	return if typeof(SequenceId) == "number" then SequenceId else nil
end

local function isAssistantSessionUpdate(Update): boolean --[[ Line: 23 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Set (copy)
	local SessionUpdate = Update.sessionUpdate
	
	return typeof(SessionUpdate) == "string" and Set[SessionUpdate] == true
end

local function orderHistoryItems(List)
	-- upvalues: getHistorySequenceId (copy)
	local List1 = {}
	
	for OriginalIndex, Update in List do
		table.insert(List1, {
			update = Update,
			originalIndex = OriginalIndex,
			sequenceId = getHistorySequenceId(Update)
		})
	end
	table.sort(List1, function(A, B): boolean
		return if A.sequenceId == nil or B.sequenceId == nil then A.originalIndex < B.originalIndex else A.sequenceId < B.sequenceId
	end)
	
	return List1
end

return {
	ingestSessionHistory = function(p1, SessionId, p2, p3)
		-- upvalues: orderHistoryItems (copy), Set (copy), AcpProtocolModule (copy), isAssistantSessionUpdate (copy)
		assert(typeof(SessionId) == "string" and SessionId ~= "", "sessionId is required")
		local ActiveTurnInternals = p1.getActiveTurnInternals(SessionId)
		
		if ActiveTurnInternals == nil then
			return {}
		end
		local SequenceIds = {}
		
		for _, Value in orderHistoryItems(p2) do
			local SequenceId = Value.sequenceId
			
			if SequenceId ~= nil and (p3 == nil or p3 < SequenceId) then
				local IsAssistantSessionUpdate: boolean = isAssistantSessionUpdate(Value.update)
				
				if if IsAssistantSessionUpdate then ActiveTurnInternals.dispatchFrame({
					kind = "notification",
					notification = {
						method = AcpProtocolModule.Notifications.SessionUpdate,
						params = { sessionId = SessionId, update = Value.update }
					}
				}, { sequenceNumber = SequenceId }, false) else ActiveTurnInternals.noteProcessedSequenceNumber(SequenceId) then
					table.insert(SequenceIds, SequenceId)
				end
				if ActiveTurnInternals.isDone() then
					p1.onTurnDone(ActiveTurnInternals)
					
					return SequenceIds
				end
			end
		end
		return SequenceIds
	end
}