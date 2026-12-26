-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.8ms ]]

local NotificationService = game:GetService("NotificationService")
local RealtimeDeliveryModule = require(script:FindFirstAncestor("DataHydration").Parent.RealtimeDelivery)
local AcpProtocolModule = require(script.Parent.AcpProtocol)
local DebugModule = require(script.Parent.Parent.debug)
local ParseFrameModule = require(script.Parent.parseFrame)
local FFlagBuildExperiencePromptQueueModule = require(script.Parent.Parent.FFlagBuildExperiencePromptQueue)
local _ = require(script.Parent.Parent.types)
local NewResult = nil
local Count = 0
local Callback = nil
local FramesReceivedCount = 0

local function isConnectionState(p1): boolean --[[ Line: 29 | Recovered 3 calls inlined by the compiler ]]
	return typeof(p1) == "EnumItem" and p1.EnumType == Enum.ConnectionState
end

local function previewString(Text: string): string --[[ Line: 33 | Recovered 3 calls inlined by the compiler ]]
	return if #Text <= 4000 then Text else string.sub(Text, 1, 4000) .. "…"
end

local function summarizeDetail(List: string, DetailType)
	-- upvalues: previewString (copy)
	if typeof(List) == "string" then
		return {
			shape = "string",
			length = #List,
			preview = previewString(List),
			detailType = DetailType
		}
	end
	if typeof(List) ~= "table" then
		return {
			shape = typeof(List),
			value = tostring(List),
			detailType = DetailType
		}
	end
	local Keys = {}
	
	for i in List do
		table.insert(Keys, i)
	end
	table.sort(Keys)
	
	return { shape = "table", keys = Keys, detailType = DetailType }
end

local function extractRawFrame(p1)
	if typeof(p1) == "string" then
		return p1
	end
	if typeof(p1) ~= "table" then
		return nil
	end
	local v1 = nil
	for _, Value in {
		"frame",
		"payload",
		"message",
		"data",
		"body"
	} do
		v1 = p1[Value]
		
		if typeof(v1) == "string" and v1 ~= "" then
			return v1
		end
	end
	return nil
end

local function extractRtnSequenceNumber(p2) --[[ Line: 86 | Recovered 2 calls inlined by the compiler ]]
	return if typeof(p2) == "table" then p2.sequence_number else nil
end

local function describeParsedFrame(p2)
	if typeof(p2) ~= "table" then
		return { kind = "unknown" }
	end
	if p2.kind ~= "notification" or typeof(p2.notification) ~= "table" then
		return if p2.kind == "response" and typeof(p2.response) == "table" then {
			kind = "response",
			id = p2.response.id,
			hasError = typeof(p2.response.error) == "table"
		} else { kind = p2.kind }
	end
	local NotificationInfo = { kind = "notification", method = p2.notification.method }
	local Params = p2.notification.params
	
	if typeof(Params) == "table" then
		NotificationInfo.sessionId = Params.sessionId
		local Update = Params.update
		
		if typeof(Update) == "table" then
			if typeof(Update.sessionUpdate) == "string" then
				NotificationInfo.sessionUpdate = Update.sessionUpdate
			end
			if Update.sessionUpdate == "state_change" then
				NotificationInfo.state = Update.state
				NotificationInfo.stopReason = Update.stop_reason
			end
		end
	end
	return NotificationInfo
end

local function onCapConnectionState(p2, p3, SequenceNumber, SeqByNamespace)
	-- upvalues: FFlagBuildExperiencePromptQueueModule (copy), DebugModule (copy), AcpProtocolModule (copy)
	if FFlagBuildExperiencePromptQueueModule and p2.noteRtnConnectionState ~= nil then
		p2.noteRtnConnectionState(p3.Name)
	end
	DebugModule.log("info", "CAP RTN connection state", {
		namespace = AcpProtocolModule.CapRtnNamespace,
		connectionState = tostring(p3),
		sequenceNumber = SequenceNumber,
		seqByNamespace = SeqByNamespace
	})
end

local function onSignalRConnectionState(p2, SequenceNumber, p3)
	-- upvalues: AcpProtocolModule (copy), DebugModule (copy)
	DebugModule.log("info", "SignalR connection state", {
		connectionState = tostring(p2),
		sequenceNumber = SequenceNumber,
		capNamespace = AcpProtocolModule.CapRtnNamespace,
		capSequenceNumber = if typeof(p3) == "table" then p3[AcpProtocolModule.CapRtnNamespace] else nil
	})
end

local function onCapEvent(p2, p3, DetailType)
	-- upvalues: FramesReceivedCount (ref), DebugModule (copy), AcpProtocolModule (copy), summarizeDetail (copy), extractRawFrame (copy), ParseFrameModule (copy), describeParsedFrame (copy), extractRtnSequenceNumber (copy), previewString (copy)
	FramesReceivedCount += 1
	local MessageIndex: number = FramesReceivedCount
	DebugModule.log("info", "CAP RTN message received", {
		namespace = AcpProtocolModule.CapRtnNamespace,
		messageIndex = MessageIndex,
		sequenceNumber = extractRtnSequenceNumber(p3),
		summary = summarizeDetail(p3, DetailType)
	})
	local ExtractRawFrameResult: string = extractRawFrame(p3)
	
	if ExtractRawFrameResult == nil then
		DebugModule.log("warn", "CAP RTN message has no parseable frame field", {
			hint = "Expected string body or table key frame|payload|message|data|body",
			namespace = AcpProtocolModule.CapRtnNamespace,
			messageIndex = MessageIndex,
			summary = summarizeDetail(p3, DetailType)
		})
		
		return
	end
	DebugModule.log("info", "CAP RTN raw frame", {
		namespace = AcpProtocolModule.CapRtnNamespace,
		messageIndex = MessageIndex,
		length = #ExtractRawFrameResult,
		preview = previewString(ExtractRawFrameResult)
	})
	local ParseFrameModuleResult = ParseFrameModule(ExtractRawFrameResult)
	
	if ParseFrameModuleResult == nil then
		DebugModule.log("warn", "CAP frame dropped (parseFrame returned nil)", {
			hint = "Expected JSON-RPC notification or response",
			messageIndex = MessageIndex,
			preview = previewString(ExtractRawFrameResult)
		})
		
		return
	end
	local DescribeParsedFrameResult = describeParsedFrame(ParseFrameModuleResult)
	DebugModule.log("info", "CAP frame ingested", {
		messageIndex = MessageIndex,
		parsed = DescribeParsedFrameResult
	})
	p2.ingestFrame(ParseFrameModuleResult, { sequenceNumber = extractRtnSequenceNumber(p3) })
	
	if ParseFrameModuleResult.kind == "response" then
		DebugModule.log("info", "CAP response ingested", {
			messageIndex = MessageIndex,
			parsed = DescribeParsedFrameResult
		})
		
		return
	end
	local SessionId = DescribeParsedFrameResult.sessionId
	
	local function logTurnSnapshot(Message)
		-- upvalues: SessionId (copy), p2 (copy), DebugModule (upval), MessageIndex (copy)
		if typeof(SessionId) ~= "string" then return end
		local ActiveTurnHandle = p2.getActiveTurnHandle(SessionId)
		
		if ActiveTurnHandle ~= nil then
			DebugModule.log("info", Message, {
				messageIndex = MessageIndex,
				turn = DebugModule.formatTurnState(ActiveTurnHandle.state(false))
			})
		end
	end
	
	if DescribeParsedFrameResult.sessionUpdate == "agent_message_chunk" or DescribeParsedFrameResult.sessionUpdate == "state_change" then
		logTurnSnapshot(`CAP turn state after {DescribeParsedFrameResult.sessionUpdate}`)
	end
end

local function onNamespaceSignal(p2, p3, DetailType, SeqByNamespace)
	-- upvalues: onCapConnectionState (copy), onCapEvent (copy), isConnectionState (copy)
	if isConnectionState(p3) then
		onCapConnectionState(p2, p3, DetailType, SeqByNamespace)
	else
		onCapEvent(p2, p3, DetailType)
	end
end

local function ensureReceiver() --[[ Line: 247 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: NewResult (ref), RealtimeDeliveryModule (copy), NotificationService (copy)
	if NewResult == nil then
		NewResult = RealtimeDeliveryModule.RobloxEventReceiver.new(NotificationService)
	end
end

local function subscribeCapNamespace(p2)
	-- upvalues: AcpProtocolModule (copy), DebugModule (copy), NewResult (ref), onCapConnectionState (copy), onCapEvent (copy), onSignalRConnectionState (copy), isConnectionState (copy)
	local CapRtnNamespace = AcpProtocolModule.CapRtnNamespace
	DebugModule.log("info", "listening on CAP RTN namespace (SignalR topic)", {
		via = "NotificationService.RobloxEventReceived + RobloxConnectionChanged",
		namespace = CapRtnNamespace
	})
	local ObserveEventResult = NewResult:observeEvent(CapRtnNamespace, function(p3, DetailType, SeqByNamespace)
		-- upvalues: p2 (copy), onCapConnectionState (upval), onCapEvent (upval), isConnectionState (upval)
		if isConnectionState(p3) then
			onCapConnectionState(p2, p3, DetailType, SeqByNamespace)
		else
			onCapEvent(p2, p3, DetailType)
		end
	end)
	local SignalR = NewResult:observeEvent("signalR", function(p3, SequenceNumber, p4)
		-- upvalues: onSignalRConnectionState (upval), isConnectionState (upval)
		if isConnectionState(p3) then
			onSignalRConnectionState(p3, SequenceNumber, p4)
		end
	end)
	
	return function()
		-- upvalues: ObserveEventResult (copy), SignalR (copy)
		ObserveEventResult:Disconnect()
		SignalR:Disconnect()
	end
end

return function(p2)
	-- upvalues: NewResult (ref), RealtimeDeliveryModule (copy), NotificationService (copy), Count (ref), Callback (ref), FramesReceivedCount (ref), subscribeCapNamespace (copy), DebugModule (copy), AcpProtocolModule (copy), ensureReceiver (copy)
	ensureReceiver()
	Count += 1
	
	if Callback == nil then
		FramesReceivedCount = 0
		Callback = subscribeCapNamespace(p2)
		DebugModule.log("info", "CAP RTN listener active — waiting for SignalR posts", { namespace = AcpProtocolModule.CapRtnNamespace })
	end
	return function()
		-- upvalues: Count (upval), Callback (upval), DebugModule (upval), AcpProtocolModule (upval), FramesReceivedCount (upval)
		Count -= 1
		
		if Count <= 0 and Callback then
			Callback()
			Callback = nil
			Count = 0
			DebugModule.log("info", "CAP RTN listener stopped", {
				namespace = AcpProtocolModule.CapRtnNamespace,
				framesReceivedCount = FramesReceivedCount
			})
		end
	end
end