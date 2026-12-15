local SignalsModule = require(script:FindFirstAncestor("DataHydration").Parent.Signals)

local function makeRequestHandle()
	-- upvalues: SignalsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal({ status = "pending" })
	
	return {
		state = Signal,
		dispose = function() end
	}, function(Result)
		-- upvalues: Signal2 (copy)
		Signal2({ status = "succeeded", result = Result })
	end, function(p1)
		-- upvalues: Signal2 (copy)
		Signal2({ status = "failed", error = p1 })
	end
end

local function makeTurnHandle(SessionId)
	-- upvalues: SignalsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal({
		requestId = nil,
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
		assistantMessages = {},
		assistantMessageOrder = {},
		pendingAgentMessageContent = {},
		activitySlots = {},
		activityItems = {},
		toolCalls = {}
	})
	local Signal1, Signal2_1 = SignalsModule.createSignal(false)
	local Flag = false
	local TurnId = nil
	local t = {}
	local Count = 0
	local t1 = {}
	local v1 = nil
	local v2 = nil
	local v3 = nil
	local Total = 0
	local WaitingOnClient = false
	
	local function noteProcessedSequenceNumber(Key)
		-- upvalues: t1 (copy), v1 (ref), v2 (ref), v3 (ref), Total (ref)
		if t1[Key] == true then return end
		t1[Key] = true
		
		if v1 == nil then
			v1 = Key
			v2 = Key
			v3 = Key
		elseif v1 < Key then
			Total += Key - v1 - 1
			v1 = Key
		elseif Key < v2 then
			Total += v2 - Key - 1
			v2 = Key
			v3 = Key
		else
			Total -= 1
		end
		if v3 ~= nil then
			local Count: number = v3
			while t1[Count + 1] == true do
				Count += 1
			end
			v3 = Count
		end
	end
	
	return {
		state = Signal,
		getTurnId = function()
			-- upvalues: TurnId (ref)
			return TurnId
		end,
		onNotification = function(p1)
			-- upvalues: Count (ref), t (copy)
			Count += 1
			local Count1: number = Count
			t[Count1] = p1
			
			return function()
				-- upvalues: t (upval), Count1 (copy)
				t[Count1] = nil
			end
		end,
		getLatestProcessedSequenceNumber = function()
			-- upvalues: v1 (ref)
			return v1
		end,
		getContiguousProcessedSequenceNumber = function()
			-- upvalues: v3 (ref)
			return v3
		end,
		hasSequenceGap = function(): boolean
			-- upvalues: Total (ref)
			return Total > 0
		end,
		isWaitingOnClient = function()
			-- upvalues: WaitingOnClient (ref)
			return WaitingOnClient
		end,
		clearWaitingOnClient = function()
			-- upvalues: WaitingOnClient (ref)
			WaitingOnClient = false
		end,
		noteProcessedSequenceNumber = noteProcessedSequenceNumber,
		isAccepted = Signal1,
		cancel = function()
			-- upvalues: Flag (ref), Signal (copy), Signal2 (copy)
			Flag = true
			local Copy = table.clone(Signal(false))
			Copy.status = "cancelled"
			Copy.isDone = true
			Signal2(Copy)
		end,
		wasCancelled = function()
			-- upvalues: Flag (ref)
			return Flag
		end,
		setTurnId = function(Value)
			-- upvalues: TurnId (ref)
			TurnId = Value
		end,
		setLatestProcessedSequenceNumber = function(p1)
			-- upvalues: noteProcessedSequenceNumber (copy)
			noteProcessedSequenceNumber(p1)
		end,
		setWaitingOnClient = function(Value)
			-- upvalues: WaitingOnClient (ref)
			WaitingOnClient = Value
		end,
		emitNotification = function()
			-- upvalues: t (copy)
			for _, value in t do
				value()
			end
		end,
		markStreaming = function()
			-- upvalues: Signal (copy), Signal2 (copy)
			local Copy = table.clone(Signal(false))
			Copy.status = "streaming"
			Signal2(Copy)
		end,
		markAccepted = function()
			-- upvalues: Signal2_1 (copy)
			Signal2_1(true)
		end,
		fail = function()
			-- upvalues: Signal (copy), Signal2 (copy)
			local Copy = table.clone(Signal(false))
			Copy.status = "failed"
			Copy.isDone = true
			Signal2(Copy)
		end
	}, function(p1)
		-- upvalues: Signal (copy), Signal2 (copy)
		local v4 = nil
		if p1 == nil then
			v4 = table.clone(Signal(false))
			v4.status = "succeeded"
			v4.isDone = true
		else
			v4 = p1
		end
		Signal2(v4)
	end
end

return {
	Types = require(script.Parent.Parent.types),
	makeRequestHandle = makeRequestHandle,
	makeImmediateSuccess = function(p1)
		-- upvalues: makeRequestHandle (copy)
		local RequestHandle, RequestHandle2 = makeRequestHandle()
		RequestHandle2(p1)
		
		return RequestHandle
	end,
	makeImmediateFailure = function(p1)
		-- upvalues: makeRequestHandle (copy)
		local RequestHandle, _, RequestHandle3 = makeRequestHandle()
		RequestHandle3(p1)
		
		return RequestHandle
	end,
	makeImmediateFailureWithCode = function(p1, ErrorCode)
		-- upvalues: SignalsModule (copy)
		return {
			state = SignalsModule.createSignal({ status = "failed", error = p1, errorCode = ErrorCode }),
			dispose = function() end
		}
	end,
	makeTurnHandle = makeTurnHandle,
	defaultDeps = function()
		-- upvalues: makeRequestHandle (copy), makeTurnHandle (copy)
		local InitializeCalls = {}
		local SessionNewCalls = {}
		local SessionLoadCalls = {}
		local SessionLoadResults = {}
		local SessionSyncCalls = {}
		local SessionSyncResults = {}
		local SessionPromptCalls = {}
		local IngestSessionHistoryCalls = {}
		local IngestSessionHistoryResults = {}
		local t = {}
		local TurnHandles = {}
		local List = {}
		
		return {
			deps = {
				rpcTimeoutSeconds = 5,
				initialize = function(_)
					-- upvalues: InitializeCalls (copy), makeRequestHandle (upval)
					table.insert(InitializeCalls, #InitializeCalls + 1)
					local config = { protocolVersion = 2 }
					local RequestHandle, RequestHandle2 = makeRequestHandle()
					RequestHandle2(config)
					
					return RequestHandle
				end,
				sessionNew = function(p1)
					-- upvalues: SessionNewCalls (copy), makeRequestHandle (upval)
					table.insert(SessionNewCalls, p1)
					local config = { sessionId = "cas-session-1" }
					local RequestHandle, RequestHandle2 = makeRequestHandle()
					RequestHandle2(config)
					
					return RequestHandle
				end,
				sessionLoad = function(SessionId, Params)
					-- upvalues: SessionLoadCalls (copy), SessionLoadResults (copy), makeRequestHandle (upval)
					table.insert(SessionLoadCalls, { sessionId = SessionId, params = Params })
					local SessionLoadResult = SessionLoadResults[#SessionLoadCalls] or {}
					
					if SessionLoadResult.history == nil and SessionLoadResult.nextHistoryPageToken == nil then
						local config = { history = SessionLoadResult }
						local RequestHandle1, RequestHandle2_1 = makeRequestHandle()
						RequestHandle2_1(config)
						
						return RequestHandle1
					else
						local RequestHandle, RequestHandle2 = makeRequestHandle()
						RequestHandle2(SessionLoadResult)
						
						return RequestHandle
					end
				end,
				sessionSync = function(SessionId, Params)
					-- upvalues: SessionSyncCalls (copy), SessionSyncResults (copy), makeRequestHandle (upval)
					table.insert(SessionSyncCalls, { sessionId = SessionId, params = Params })
					local SessionSyncResult = SessionSyncResults[#SessionSyncCalls]
					
					if SessionSyncResult == nil then
						local config = { hasMore = false, events = {} }
						local RequestHandle, RequestHandle2 = makeRequestHandle()
						RequestHandle2(config)
						
						return RequestHandle
					elseif SessionSyncResult.events == nil and SessionSyncResult.maxSequenceId == nil and SessionSyncResult.nextPageToken == nil and SessionSyncResult.hasMore == nil then
						local config = { hasMore = false, events = SessionSyncResult }
						local RequestHandle3, RequestHandle2_2 = makeRequestHandle()
						RequestHandle2_2(config)
						
						return RequestHandle3
					else
						local RequestHandle1, RequestHandle2_1 = makeRequestHandle()
						RequestHandle2_1(SessionSyncResult)
						
						return RequestHandle1
					end
				end,
				sessionPrompt = function(p1)
					-- upvalues: SessionPromptCalls (copy), makeTurnHandle (upval), TurnHandles (copy), List (copy)
					table.insert(SessionPromptCalls, p1)
					local TurnHandle, TurnHandle2 = makeTurnHandle(p1.sessionId)
					table.insert(TurnHandles, TurnHandle)
					table.insert(List, TurnHandle2)
					
					return TurnHandle
				end,
				ingestSessionHistory = function(SessionId, History, AfterSequenceId)
					-- upvalues: IngestSessionHistoryCalls (copy), IngestSessionHistoryResults (copy), t (copy), TurnHandles (copy)
					table.insert(IngestSessionHistoryCalls, {
						sessionId = SessionId,
						history = History,
						afterSequenceId = AfterSequenceId
					})
					local IngestSessionHistoryResult = IngestSessionHistoryResults[#IngestSessionHistoryCalls]
					
					if IngestSessionHistoryResult ~= nil then
						return IngestSessionHistoryResult
					end
					local List = {}
					
					for _, value in History do
						local SequenceId = value.sequenceId
						
						if typeof(SequenceId) == "number" and (AfterSequenceId == nil or AfterSequenceId < SequenceId) then
							if t[SequenceId] ~= true then
								t[SequenceId] = true
								table.insert(List, SequenceId)
							end
							local TurnHandle = TurnHandles[#TurnHandles]
							
							if TurnHandle ~= nil and TurnHandle.noteProcessedSequenceNumber ~= nil then
								TurnHandle.noteProcessedSequenceNumber(SequenceId)
							end
						end
					end
					return List
				end,
				submitToolResult = function(_)
					-- upvalues: makeRequestHandle (upval)
					local RequestHandle, RequestHandle2 = makeRequestHandle()
					RequestHandle2(nil)
					
					return RequestHandle
				end,
				getActiveTurnHandle = function(_)
					-- upvalues: TurnHandles (copy)
					return TurnHandles[#TurnHandles]
				end,
				onCasSessionIdChanged = function(_) end
			},
			initializeCalls = InitializeCalls,
			sessionNewCalls = SessionNewCalls,
			sessionLoadCalls = SessionLoadCalls,
			sessionLoadResults = SessionLoadResults,
			sessionSyncCalls = SessionSyncCalls,
			sessionSyncResults = SessionSyncResults,
			sessionPromptCalls = SessionPromptCalls,
			ingestSessionHistoryCalls = IngestSessionHistoryCalls,
			ingestSessionHistoryResults = IngestSessionHistoryResults,
			turnHandles = TurnHandles,
			finishLastTurn = function(p1)
				-- upvalues: List (copy)
				local Entry: (any) -> () = List[#List]
				
				if Entry ~= nil then
					Entry(p1)
				end
			end
		}
	end,
	awaitTurnHandle = function(p1, p2)
		local NewClockTime = os.clock() + (p2 or 3)
		while p1.getTurnHandle(false) == nil and (p1.getSetupError(false) == nil and NewClockTime >= os.clock()) do
			task.wait()
		end
	end,
	waitFor = function(p3, p4)
		local NewClockTime = os.clock() + (p4 or 3)
		while not p3() and NewClockTime >= os.clock() do
			task.wait()
		end
	end
}