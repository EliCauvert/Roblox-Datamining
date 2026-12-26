-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 18.0ms ]]

local _ = require(script.Parent.types)
local FFlagBuildExperienceThoughtStatusModule = require(script.Parent.FFlagBuildExperienceThoughtStatus)

local function getSequenceIndex(p1) --[[ Line: 43 | Recovered 6 calls inlined by the compiler ]]
	local SequenceNumber = if p1 == nil then nil else p1.sequenceNumber
	
	return if typeof(SequenceNumber) == "number" and not (SequenceNumber < 0) then SequenceNumber + 1 else nil
end

local function getMessageId(p1) --[[ Line: 51 | Recovered 3 calls inlined by the compiler ]]
	local MessageId = p1.messageId
	
	return if typeof(MessageId) == "string" and MessageId ~= "" then MessageId else nil
end

local function cloneArray(Content) --[[ Line: 56 | Recovered 2 calls inlined by the compiler ]]
	local List = {}
	
	for _, Value in Content do
		table.insert(List, Value)
	end
	return List
end

local function contentBlocksToText(PendingAgentMessageContent): string
	local List = {}
	
	for _, Value in PendingAgentMessageContent do
		if Value.type == "text" and typeof(Value.text) == "string" then
			table.insert(List, Value.text)
		end
	end
	return table.concat(List)
end

local function messageMapToText(AssistantMessages, AssistantMessageOrder): string
	-- upvalues: contentBlocksToText (copy)
	local List = {}
	
	for _, Value in AssistantMessageOrder do
		local AssistantMessage = AssistantMessages[Value]
		
		if AssistantMessage ~= nil then
			table.insert(List, contentBlocksToText(AssistantMessage))
		end
	end
	return table.concat(List)
end

local function ensureMessageOrder(List, p1)
	for _, Value in List do
		if Value == p1 then
			return List
		end
	end
	local List1 = {}
	
	for _, Value1 in List do
		table.insert(List1, Value1)
	end
	table.insert(List1, p1)
	
	return List1
end

local function replaceMessageContent(Tbl, List, Key, p2)
	-- upvalues: cloneArray (copy)
	local Copy = table.clone(Tbl)
	Copy[Key] = cloneArray(p2)
	
	for _, Value in List do
		if Value == Key then
			return Copy, List
		end
	end
	local List1 = {}
	
	for _, Value1 in List do
		table.insert(List1, Value1)
	end
	table.insert(List1, Key)
	
	return Copy, List1
end

local function appendMessageContent(Tbl, List, Key, p3)
	local Copy = table.clone(Tbl)
	local Entry = Copy[Key]
	local List1 = nil
	
	if Entry == nil then
		List1 = {}
	else
		List1 = {}
		
		for _, Value in Entry do
			table.insert(List1, Value)
		end
	end
	table.insert(List1, p3)
	Copy[Key] = List1
	
	for _, Value1 in List do
		if Value1 == Key then
			return Copy, List
		end
	end
	local List2 = {}
	
	for _, Value2 in List do
		table.insert(List2, Value2)
	end
	table.insert(List2, Key)
	
	return Copy, List2
end

local function buildActivityItems(ActivitySlots, ToolCalls)
	-- upvalues: FFlagBuildExperienceThoughtStatusModule (copy)
	local List = {}
	local List1 = {}
	
	for ActivitySlot in ActivitySlots do
		table.insert(List1, ActivitySlot)
	end
	table.sort(List1)
	
	for _, Value in List1 do
		local ActivitySlot1 = ActivitySlots[Value]
		
		if ActivitySlot1.kind == "agent_message" then
			table.insert(List, { kind = "agent_message", text = ActivitySlot1.text })
		elseif FFlagBuildExperienceThoughtStatusModule and ActivitySlot1.kind == "thought" then
			table.insert(List, { kind = "thought", text = ActivitySlot1.text })
		elseif ActivitySlot1.kind == "tool_call" then
			local ToolCall = ToolCalls[ActivitySlot1.toolCallId]
			table.insert(List, {
				kind = "tool_call",
				toolCallId = ActivitySlot1.toolCallId,
				title = if ToolCall then ToolCall.title else nil,
				status = if ToolCall then ToolCall.status else nil
			})
		end
	end
	return List
end

local function refreshActivityItems(EmptyTurnState) --[[ Line: 159 | Recovered 10 calls inlined by the compiler ]]
	-- upvalues: buildActivityItems (copy)
	EmptyTurnState.activityItems = buildActivityItems(EmptyTurnState.activitySlots, EmptyTurnState.toolCalls)
end

local function recordActivitySlotAtIndex(p4, PendingAgentMessageSequenceIndex: number, AgentMessageInfo) --[[ Line: 163 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: buildActivityItems (copy), refreshActivityItems (copy)
	if not (PendingAgentMessageSequenceIndex <= 0) then
		local Copy = table.clone(p4.activitySlots)
		Copy[PendingAgentMessageSequenceIndex] = AgentMessageInfo
		p4.activitySlots = Copy
		refreshActivityItems(p4)
	end
end

local function recordActivitySlot(p4, p5, p6)
	-- upvalues: buildActivityItems (copy), getSequenceIndex (copy), refreshActivityItems (copy)
	local SequenceIndex = getSequenceIndex(p5)
	
	if SequenceIndex == nil then return end
	if not (SequenceIndex <= 0) then
		local Copy = table.clone(p4.activitySlots)
		Copy[SequenceIndex] = p6
		p4.activitySlots = Copy
		refreshActivityItems(p4)
	end
end

local function recordToolCallSequenceSlot(p4, p5, ToolCallId)
	-- upvalues: buildActivityItems (copy), getSequenceIndex (copy), refreshActivityItems (copy)
	local ToolCallInfo = { kind = "tool_call", toolCallId = ToolCallId }
	local SequenceIndex = getSequenceIndex(p5)
	
	if SequenceIndex == nil then return end
	if not (SequenceIndex <= 0) then
		local Copy = table.clone(p4.activitySlots)
		Copy[SequenceIndex] = ToolCallInfo
		p4.activitySlots = Copy
		refreshActivityItems(p4)
	end
end

local function hasToolCallActivitySlot(p4, ToolCallId): boolean
	for _, ActivitySlot in p4.activitySlots do
		if ActivitySlot.kind == "tool_call" and ActivitySlot.toolCallId == ToolCallId then
			return true
		end
	end
	return false
end

local function clearPendingAgentMessage(EmptyTurnState) --[[ Line: 196 | Recovered 4 calls inlined by the compiler ]]
	EmptyTurnState.pendingAgentMessageId = nil
	EmptyTurnState.pendingAgentMessageContent = {}
	EmptyTurnState.pendingAgentMessageSequenceIndex = nil
end

local function appendPendingAgentMessage(EmptyTurnState, PendingAgentMessageId, Content, p5)
	-- upvalues: contentBlocksToText (copy), buildActivityItems (copy), clearPendingAgentMessage (copy), refreshActivityItems (copy), getSequenceIndex (copy), recordActivitySlotAtIndex (copy)
	if EmptyTurnState.pendingAgentMessageId ~= nil and EmptyTurnState.pendingAgentMessageId ~= PendingAgentMessageId then
		local ContentBlocksToTextResult = contentBlocksToText(EmptyTurnState.pendingAgentMessageContent)
		
		if ContentBlocksToTextResult ~= "" then
			local PendingAgentMessageSequenceIndex: number = EmptyTurnState.pendingAgentMessageSequenceIndex
			
			if PendingAgentMessageSequenceIndex ~= nil then
				local AgentMessageInfo = { kind = "agent_message", text = ContentBlocksToTextResult }
				recordActivitySlotAtIndex(EmptyTurnState, PendingAgentMessageSequenceIndex, AgentMessageInfo)
			end
		end
		clearPendingAgentMessage(EmptyTurnState)
	end
	local List = {}
	
	for _, Value in EmptyTurnState.pendingAgentMessageContent do
		table.insert(List, Value)
	end
	table.insert(List, Content)
	EmptyTurnState.pendingAgentMessageId = PendingAgentMessageId
	EmptyTurnState.pendingAgentMessageContent = List
	
	if EmptyTurnState.pendingAgentMessageSequenceIndex == nil then
		EmptyTurnState.pendingAgentMessageSequenceIndex = getSequenceIndex(p5)
	end
end

local function flushPendingAgentMessageToActivity(EmptyTurnState)
	-- upvalues: contentBlocksToText (copy), buildActivityItems (copy), clearPendingAgentMessage (copy), refreshActivityItems (copy), recordActivitySlotAtIndex (copy)
	local ContentBlocksToTextResult = contentBlocksToText(EmptyTurnState.pendingAgentMessageContent)
	
	if ContentBlocksToTextResult ~= "" then
		local PendingAgentMessageSequenceIndex: number = EmptyTurnState.pendingAgentMessageSequenceIndex
		
		if PendingAgentMessageSequenceIndex ~= nil then
			local AgentMessageInfo = { kind = "agent_message", text = ContentBlocksToTextResult }
			recordActivitySlotAtIndex(EmptyTurnState, PendingAgentMessageSequenceIndex, AgentMessageInfo)
		end
	end
	clearPendingAgentMessage(EmptyTurnState)
end

local function flushPendingAgentMessageToAssistant(EmptyTurnState)
	-- upvalues: appendMessageContent (copy), messageMapToText (copy), clearPendingAgentMessage (copy)
	local PendingAgentMessageId = EmptyTurnState.pendingAgentMessageId
	
	if PendingAgentMessageId == nil then
		clearPendingAgentMessage(EmptyTurnState)
		
		return
	end
	local AssistantMessages = EmptyTurnState.assistantMessages
	local AssistantMessageOrder = EmptyTurnState.assistantMessageOrder
	
	for _, Value in EmptyTurnState.pendingAgentMessageContent do
		AssistantMessages, AssistantMessageOrder = appendMessageContent(AssistantMessages, AssistantMessageOrder, PendingAgentMessageId, Value)
	end
	EmptyTurnState.assistantMessages = AssistantMessages
	EmptyTurnState.assistantMessageOrder = AssistantMessageOrder
	EmptyTurnState.assistantText = messageMapToText(AssistantMessages, AssistantMessageOrder)
	clearPendingAgentMessage(EmptyTurnState)
end

local function extractRobloxMeta(p6) --[[ Line: 257 | Recovered 5 calls inlined by the compiler ]]
	local Roblox = p6._meta and p6._meta._roblox
	
	return if typeof(Roblox) == "table" then Roblox else nil
end

local function recordEventMeta(p6, SequenceNumber: number, p7)
	-- upvalues: extractRobloxMeta (copy)
	if typeof(SequenceNumber) ~= "number" or SequenceNumber < 0 then return end
	local ExtractRobloxMetaResult = extractRobloxMeta(p7)
	
	if ExtractRobloxMetaResult == nil then return end
	local TurnId: number = ExtractRobloxMetaResult.turnId
	local EmittedTime = ExtractRobloxMetaResult.emittedTime
	local ReferenceId = ExtractRobloxMetaResult.referenceId
	local IsTurnIdAbove: boolean = typeof(TurnId) == "number" and TurnId > 0
	local IsNotEmittedTimeMatch: boolean = typeof(EmittedTime) == "string" and EmittedTime ~= ""
	local IsNotReferenceIdMatch: boolean = typeof(ReferenceId) == "string" and ReferenceId ~= ""
	
	if not IsTurnIdAbove and not IsNotEmittedTimeMatch and not IsNotReferenceIdMatch then return end
	local T = if p6.eventMetaBySequenceId == nil then {} else table.clone(p6.eventMetaBySequenceId)
	local T1 = if T[SequenceNumber] == nil then {} else table.clone(T[SequenceNumber])
	
	if IsTurnIdAbove then
		T1.turnId = TurnId
	end
	if IsNotEmittedTimeMatch then
		T1.emittedTime = EmittedTime
	end
	if IsNotReferenceIdMatch then
		T1.referenceId = ReferenceId
	end
	T[SequenceNumber] = T1
	p6.eventMetaBySequenceId = T
end

local function extractReferenceId(p6)
	-- upvalues: extractRobloxMeta (copy)
	local ExtractRobloxMetaResult = extractRobloxMeta(p6)
	local ReferenceId = if typeof(ExtractRobloxMetaResult) == "table" then ExtractRobloxMetaResult.referenceId else nil
	
	return if typeof(ReferenceId) == "string" and ReferenceId ~= "" then ReferenceId else nil
end

local function applyToolCallUpdate(EmptyTurnState, p6, p7)
	-- upvalues: buildActivityItems (copy), extractRobloxMeta (copy), getSequenceIndex (copy), refreshActivityItems (copy)
	local ToolCallId = p6.toolCallId
	
	if typeof(ToolCallId) ~= "string" or ToolCallId == "" then return end
	local ToolCall = EmptyTurnState.toolCalls[ToolCallId]
	local NoToolCall = ToolCall == nil
	local Data = if ToolCall == nil then { toolCallId = ToolCallId } else table.clone(ToolCall)
	
	if p6.title ~= nil then
		Data.title = p6.title
	end
	if p6.kind ~= nil then
		Data.kind = p6.kind
	end
	if p6.status ~= nil then
		Data.status = p6.status
	end
	if p6.rawInput ~= nil then
		Data.rawInput = p6.rawInput
	end
	if p6.rawOutput ~= nil then
		Data.rawOutput = p6.rawOutput
	end
	if p6.content ~= nil then
		Data.content = p6.content
	end
	local ExtractRobloxMetaResult = extractRobloxMeta(p6)
	local TurnId = if typeof(ExtractRobloxMetaResult) == "table" then ExtractRobloxMetaResult.turnId else nil
	local TurnId1 = if typeof(TurnId) == "number" and TurnId > 0 then TurnId else nil
	
	if TurnId1 ~= nil then
		Data.turnId = TurnId1
	end
	local ExtractRobloxMetaResult1 = extractRobloxMeta(p6)
	local ReferenceId = if typeof(ExtractRobloxMetaResult1) == "table" then ExtractRobloxMetaResult1.referenceId else nil
	local ReferenceId1 = if typeof(ReferenceId) == "string" and ReferenceId ~= "" then ReferenceId else nil
	
	if ReferenceId1 ~= nil then
		Data.referenceId = ReferenceId1
	end
	local Copy = table.clone(EmptyTurnState.toolCalls)
	Copy[ToolCallId] = Data
	EmptyTurnState.toolCalls = Copy
	
	if NoToolCall then
		EmptyTurnState.toolCallCount += 1
	end
	if not NoToolCall then
		local Flag = false
		
		for _, ActivitySlot in EmptyTurnState.activitySlots do
			if ActivitySlot.kind == "tool_call" and ActivitySlot.toolCallId == ToolCallId then
				Flag = true
				break
			end
		end
		if Flag then
			refreshActivityItems(EmptyTurnState)
			
			return
		end
	end
	local ToolCallInfo = { kind = "tool_call", toolCallId = ToolCallId }
	local SequenceIndex = getSequenceIndex(p7)
	
	if SequenceIndex == nil then return end
	if not (SequenceIndex <= 0) then
		local Copy1 = table.clone(EmptyTurnState.activitySlots)
		Copy1[SequenceIndex] = ToolCallInfo
		EmptyTurnState.activitySlots = Copy1
		refreshActivityItems(EmptyTurnState)
	end
end

local function applyToolCallContentChunk(EmptyTurnState, p8, p9)
	-- upvalues: buildActivityItems (copy), getSequenceIndex (copy), refreshActivityItems (copy)
	local ToolCallId = p8.toolCallId
	local Content = p8.content
	
	if typeof(ToolCallId) ~= "string" or ToolCallId == "" or typeof(Content) ~= "table" then return end
	local ToolCall = EmptyTurnState.toolCalls[ToolCallId]
	local NoToolCall = ToolCall == nil
	local Data = if ToolCall == nil then { toolCallId = ToolCallId } else table.clone(ToolCall)
	local Content1 = Data.content
	local Content2 = nil
	
	if Content1 == nil then
		Content2 = {}
	else
		Content2 = {}
		
		for _, Value in Content1 do
			table.insert(Content2, Value)
		end
	end
	table.insert(Content2, Content)
	Data.content = Content2
	local Copy = table.clone(EmptyTurnState.toolCalls)
	Copy[ToolCallId] = Data
	EmptyTurnState.toolCalls = Copy
	
	if NoToolCall then
		EmptyTurnState.toolCallCount += 1
	end
	if not NoToolCall then
		local Flag = false
		
		for _, ActivitySlot in EmptyTurnState.activitySlots do
			if ActivitySlot.kind == "tool_call" and ActivitySlot.toolCallId == ToolCallId then
				Flag = true
				break
			end
		end
		if Flag then
			refreshActivityItems(EmptyTurnState)
			
			return
		end
	end
	local ToolCallInfo = { kind = "tool_call", toolCallId = ToolCallId }
	local SequenceIndex = getSequenceIndex(p9)
	
	if SequenceIndex == nil then return end
	if not (SequenceIndex <= 0) then
		local Copy1 = table.clone(EmptyTurnState.activitySlots)
		Copy1[SequenceIndex] = ToolCallInfo
		EmptyTurnState.activitySlots = Copy1
		refreshActivityItems(EmptyTurnState)
	end
end

return {
	applySessionUpdate = function(Tbl, p10, p11)
		-- upvalues: recordEventMeta (copy), FFlagBuildExperienceThoughtStatusModule (copy), flushPendingAgentMessageToAssistant (copy), flushPendingAgentMessageToActivity (copy), messageMapToText (copy), appendPendingAgentMessage (copy), applyToolCallUpdate (copy), applyToolCallContentChunk (copy), buildActivityItems (copy), cloneArray (copy), getMessageId (copy), getSequenceIndex (copy), refreshActivityItems (copy)
		local SessionUpdate = p10.sessionUpdate
		local Copy = table.clone(Tbl)
		recordEventMeta(Copy, if p11 == nil then nil else p11.sequenceNumber, p10)
		
		if Copy.status == "queued" then
			Copy.status = "streaming"
		end
		if SessionUpdate ~= "agent_message_chunk" and (not FFlagBuildExperienceThoughtStatusModule or SessionUpdate ~= "agent_thought_chunk") then
			if SessionUpdate == "state_change" and p10.state == "idle" then
				flushPendingAgentMessageToAssistant(Copy)
			else
				flushPendingAgentMessageToActivity(Copy)
			end
		end
		if SessionUpdate == "agent_message" then
			local MessageId = getMessageId(p10)
			local Content = p10.content
			
			if MessageId ~= nil and typeof(Content) == "table" then
				local AssistantMessageOrder = Copy.assistantMessageOrder
				local Copy1 = table.clone(Copy.assistantMessages)
				Copy1[MessageId] = cloneArray(Content)
				local AssistantMessageOrder1 = nil
				
				for _, Value in AssistantMessageOrder do
					if Value == MessageId then
						AssistantMessageOrder1 = AssistantMessageOrder
						Copy.assistantMessages = Copy1
						Copy.assistantMessageOrder = AssistantMessageOrder1
						Copy.assistantText = messageMapToText(Copy.assistantMessages, Copy.assistantMessageOrder)
						
						return Copy
					end
				end
				local List = {}
				
				for _, Value1 in AssistantMessageOrder do
					table.insert(List, Value1)
				end
				table.insert(List, MessageId)
				AssistantMessageOrder1 = List
				Copy.assistantMessages = Copy1
				Copy.assistantMessageOrder = AssistantMessageOrder1
				Copy.assistantText = messageMapToText(Copy.assistantMessages, Copy.assistantMessageOrder)
				
				return Copy
			end
		elseif SessionUpdate == "agent_message_chunk" then
			local MessageId = getMessageId(p10)
			local Content = p10.content
			
			if MessageId ~= nil and typeof(Content) == "table" then
				appendPendingAgentMessage(Copy, MessageId, Content, p11)
				
				return Copy
			end
		else
			if SessionUpdate == "tool_call_update" then
				applyToolCallUpdate(Copy, p10, p11)
				
				return Copy
			end
			if SessionUpdate == "tool_call_content_chunk" then
				applyToolCallContentChunk(Copy, p10, p11)
				
				return Copy
			end
			if SessionUpdate == "state_change" then
				if p10.state == "running" or p10.state == "requires_action" then
					Copy.status = "streaming"
					
					return Copy
				end
				if p10.state == "idle" then
					local StopReason = p10.stop_reason
					
					if typeof(StopReason) == "string" then
						Copy.stopReason = StopReason
					else
						Copy.stopReason = "end_turn"
					end
					Copy.status = if Copy.stopReason == "cancelled" then "cancelled" else "succeeded"
					Copy.isDone = true
					
					return Copy
				end
			elseif SessionUpdate == "agent_thought_chunk" then
				local Content = p10.content
				
				if FFlagBuildExperienceThoughtStatusModule and typeof(Content) == "table" and typeof(Content.text) == "string" and Content.text ~= "" then
					Copy.latestThought = { messageId = getMessageId(p10), text = Content.text }
					local ThoughtInfo = { kind = "thought", text = Content.text }
					local SequenceIndex = getSequenceIndex(p11)
					
					if SequenceIndex == nil then
						return Copy
					elseif SequenceIndex <= 0 then
						return Copy
					else
						local Copy2 = table.clone(Copy.activitySlots)
						Copy2[SequenceIndex] = ThoughtInfo
						Copy.activitySlots = Copy2
						refreshActivityItems(Copy)
						
						return Copy
					end
				end
			elseif SessionUpdate == "session_info_update" then
				Copy.infoUpdate = { title = p10.title }
			end
		end
		return Copy
	end,
	createEmptyTurnState = function(SessionId, RequestId)
		return {
			status = "queued",
			assistantText = "",
			pendingAgentMessageId = nil,
			pendingAgentMessageSequenceIndex = nil,
			toolCallCount = 0,
			infoUpdate = nil,
			stopReason = nil,
			error = nil,
			errorCode = nil,
			isDone = false,
			sessionId = SessionId,
			requestId = RequestId,
			assistantMessages = {},
			assistantMessageOrder = {},
			pendingAgentMessageContent = {},
			activitySlots = {},
			activityItems = {},
			toolCalls = {},
			eventMetaBySequenceId = {}
		}
	end,
	extractTurnId = function(p12)
		-- upvalues: extractRobloxMeta (copy)
		local ExtractRobloxMetaResult = extractRobloxMeta(p12)
		local TurnId = if typeof(ExtractRobloxMetaResult) == "table" then ExtractRobloxMetaResult.turnId else nil
		
		return if typeof(TurnId) == "number" and TurnId > 0 then TurnId else nil
	end
}