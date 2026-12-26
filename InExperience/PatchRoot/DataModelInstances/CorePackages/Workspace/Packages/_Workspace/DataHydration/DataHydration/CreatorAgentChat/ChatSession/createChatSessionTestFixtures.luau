-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.3ms ]]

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
	local T = {}
	local Count = 0
	local T1 = {}
	local LatestProcessedSequenceNumber = nil
	local LatestProcessedSequenceNumber1 = nil
	local Total = 0
	
	return {
		state = Signal,
		getTurnId = function()
			-- upvalues: TurnId (ref)
			return TurnId
		end,
		onNotification = function(p1)
			-- upvalues: Count (ref), T (copy)
			Count += 1
			local Count1: number = Count
			T[Count1] = p1
			
			return function()
				-- upvalues: T (upval), Count1 (copy)
				T[Count1] = nil
			end
		end,
		getLatestProcessedSequenceNumber = function()
			-- upvalues: LatestProcessedSequenceNumber (ref)
			return LatestProcessedSequenceNumber
		end,
		hasSequenceGap = function(): boolean
			-- upvalues: Total (ref)
			return Total > 0
		end,
		noteProcessedSequenceNumber = function(SequenceId)
			-- upvalues: T1 (copy), LatestProcessedSequenceNumber (ref), LatestProcessedSequenceNumber1 (ref), Total (ref)
			if T1[SequenceId] == true then return end
			T1[SequenceId] = true
			
			if LatestProcessedSequenceNumber == nil then
				LatestProcessedSequenceNumber = SequenceId
				LatestProcessedSequenceNumber1 = SequenceId
				
				return
			end
			if LatestProcessedSequenceNumber < SequenceId then
				Total += SequenceId - LatestProcessedSequenceNumber - 1
				LatestProcessedSequenceNumber = SequenceId
				
				return
			end
			if SequenceId < LatestProcessedSequenceNumber1 then
				Total += LatestProcessedSequenceNumber1 - SequenceId - 1
				LatestProcessedSequenceNumber1 = SequenceId
			else
				Total -= 1
			end
		end,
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
		setLatestProcessedSequenceNumber = function(Value)
			-- upvalues: T1 (copy), LatestProcessedSequenceNumber (ref), LatestProcessedSequenceNumber1 (ref), Total (ref)
			if T1[Value] == true then return end
			T1[Value] = true
			
			if LatestProcessedSequenceNumber == nil then
				LatestProcessedSequenceNumber = Value
				LatestProcessedSequenceNumber1 = Value
				
				return
			end
			if LatestProcessedSequenceNumber < Value then
				Total += Value - LatestProcessedSequenceNumber - 1
				LatestProcessedSequenceNumber = Value
				
				return
			end
			if Value < LatestProcessedSequenceNumber1 then
				Total += LatestProcessedSequenceNumber1 - Value - 1
				LatestProcessedSequenceNumber1 = Value
			else
				Total -= 1
			end
		end,
		emitNotification = function()
			-- upvalues: T (copy)
			for _, Value in T do
				Value()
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
		local v1 = nil
		if p1 == nil then
			v1 = table.clone(Signal(false))
			v1.status = "succeeded"
			v1.isDone = true
		else
			v1 = p1
		end
		Signal2(v1)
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
		local SessionPromptCalls = {}
		local IngestSessionHistoryCalls = {}
		local IngestSessionHistoryResults = {}
		local T = {}
		local TurnHandles = {}
		local List = {}
		
		return {
			deps = {
				rpcTimeoutSeconds = 5,
				initialize = function(_)
					-- upvalues: InitializeCalls (copy), makeRequestHandle (upval)
					table.insert(InitializeCalls, #InitializeCalls + 1)
					local Config = { protocolVersion = 2 }
					local RequestHandle, RequestHandle2 = makeRequestHandle()
					RequestHandle2(Config)
					
					return RequestHandle
				end,
				sessionNew = function(p1)
					-- upvalues: SessionNewCalls (copy), makeRequestHandle (upval)
					table.insert(SessionNewCalls, p1)
					local Config = { sessionId = "cas-session-1" }
					local RequestHandle, RequestHandle2 = makeRequestHandle()
					RequestHandle2(Config)
					
					return RequestHandle
				end,
				sessionLoad = function(SessionId, Params)
					-- upvalues: SessionLoadCalls (copy), SessionLoadResults (copy), makeRequestHandle (upval)
					table.insert(SessionLoadCalls, { sessionId = SessionId, params = Params })
					local SessionLoadResult = SessionLoadResults[#SessionLoadCalls] or {}
					
					if SessionLoadResult.history == nil and SessionLoadResult.nextHistoryPageToken == nil then
						local Data = { history = SessionLoadResult }
						local RequestHandle1, RequestHandle2_1 = makeRequestHandle()
						RequestHandle2_1(Data)
						
						return RequestHandle1
					else
						local RequestHandle, RequestHandle2 = makeRequestHandle()
						RequestHandle2(SessionLoadResult)
						
						return RequestHandle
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
					-- upvalues: IngestSessionHistoryCalls (copy), IngestSessionHistoryResults (copy), T (copy), TurnHandles (copy)
					table.insert(IngestSessionHistoryCalls, {
						sessionId = SessionId,
						history = History,
						afterSequenceId = AfterSequenceId
					})
					local IngestSessionHistoryResult = IngestSessionHistoryResults[#IngestSessionHistoryCalls]
					
					if IngestSessionHistoryResult ~= nil then
						return IngestSessionHistoryResult
					end
					local SequenceIds = {}
					
					for _, Value in History do
						local SequenceId = Value.sequenceId
						
						if typeof(SequenceId) == "number" and (AfterSequenceId == nil or AfterSequenceId < SequenceId) then
							if T[SequenceId] ~= true then
								T[SequenceId] = true
								table.insert(SequenceIds, SequenceId)
							end
							local TurnHandle = TurnHandles[#TurnHandles]
							
							if TurnHandle ~= nil and TurnHandle.noteProcessedSequenceNumber ~= nil then
								TurnHandle.noteProcessedSequenceNumber(SequenceId)
							end
						end
					end
					return SequenceIds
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
			sessionPromptCalls = SessionPromptCalls,
			ingestSessionHistoryCalls = IngestSessionHistoryCalls,
			ingestSessionHistoryResults = IngestSessionHistoryResults,
			turnHandles = TurnHandles,
			finishLastTurn = function(p1)
				-- upvalues: List (copy)
				local Item: (any) -> () = List[#List]
				
				if Item ~= nil then
					Item(p1)
				end
			end
		}
	end,
	awaitTurnHandle = function(p1, p2)
		local NewClockTime = os.clock() + (p2 or 3)
		while p1.getTurnHandle(false) == nil and (p1.getSetupError(false) == nil and not (NewClockTime < os.clock())) do
			task.wait()
		end
	end,
	waitFor = function(p3, p4)
		local NewClockTime = os.clock() + (p4 or 3)
		while not (p3() or NewClockTime < os.clock()) do
			task.wait()
		end
	end
}