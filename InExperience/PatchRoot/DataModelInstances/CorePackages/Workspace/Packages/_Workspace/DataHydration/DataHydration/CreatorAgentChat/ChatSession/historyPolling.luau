local AcpProtocolModule = require(script.Parent.Parent.Acp.AcpProtocol)
local FFlagCreatorAgentChatUseSessionSyncModule = require(script.Parent.Parent.FFlagCreatorAgentChatUseSessionSync)
local _ = require(script.Parent.Parent.types)
local ConstantsModule = require(script.Parent.constants)
local HistoryPageUtilsModule = require(script.Parent.historyPageUtils)
local _ = require(script.Parent.sessionDeps)
local FFlagBuildExperienceHistoryPollTelemetry = require(script:FindFirstAncestor("DataHydration").Parent.SharedFlags).FFlagBuildExperienceHistoryPollTelemetry

return {
	createHistoryPolling = function(p1, Callback)
		-- upvalues: HistoryPageUtilsModule (copy), ConstantsModule (copy), AcpProtocolModule (copy), FFlagCreatorAgentChatUseSessionSyncModule (copy), FFlagBuildExperienceHistoryPollTelemetry (copy)
		local OnToolResultSubmittedForTurns = {}
		
		local function reportDroppedSequenceIds(IngestSessionHistoryResult, Callback: (any, any) -> (), PollTrigger, PriorSequenceId)
			if Callback == nil then return end
			local Config = if PollTrigger == nil then nil else {
				pollTrigger = PollTrigger,
				appliedFromThisPoll = #IngestSessionHistoryResult,
				priorSequenceId = PriorSequenceId
			}
			for _, value in IngestSessionHistoryResult do
				Callback(value, Config)
			end
		end
		
		local function pollSessionHistory(CasSessionId, AfterSequenceId, OnDroppedChatMessage, Callback1, Both, PriorSequenceId): boolean
			-- upvalues: Callback (copy), p1 (copy), HistoryPageUtilsModule (upval), reportDroppedSequenceIds (copy)
			if Callback1() then
				return false
			end
			local CallbackResult = nil
			if Callback == nil then
				local SessionLoadResult = p1.deps.sessionLoad(CasSessionId, nil)
				CallbackResult = HistoryPageUtilsModule.awaitRequestState(SessionLoadResult.state, os.clock() + p1.rpcTimeoutSeconds)
				
				if CallbackResult.status == "pending" then
					SessionLoadResult.dispose()
					
					return false
				end
			else
				CallbackResult = Callback(CasSessionId, nil, Callback1)
			end
			if Callback1() or CallbackResult.status ~= "succeeded" then
				return false
			end
			local SessionLoadHistory = HistoryPageUtilsModule.getSessionLoadHistory(CallbackResult.result)
			
			if #SessionLoadHistory == 0 or Callback1() then
				return false
			else
				p1.mergeHistoryPage(SessionLoadHistory, p1.getNextHistoryPageToken())
				local IngestSessionHistoryResult = p1.deps.ingestSessionHistory(CasSessionId, SessionLoadHistory, AfterSequenceId)
				reportDroppedSequenceIds(IngestSessionHistoryResult, OnDroppedChatMessage, Both, PriorSequenceId)
				
				return not Callback1() and #IngestSessionHistoryResult > 0
			end
		end
		
		local function noteUnmappedSequences(p2, AfterSequenceId, SessionSyncMaxSequenceId: number, SessionSyncEvents)
			local NoteProcessedSequenceNumberFunction: (any) -> () = p2.noteProcessedSequenceNumber
			
			if NoteProcessedSequenceNumberFunction == nil then return end
			local AfterSequenceId1 = AfterSequenceId
			
			if AfterSequenceId1 == nil then
				local GetContiguousProcessedSequenceNumberFunction = p2.getContiguousProcessedSequenceNumber
				
				if GetContiguousProcessedSequenceNumberFunction ~= nil then
					AfterSequenceId1 = GetContiguousProcessedSequenceNumberFunction()
				end
				if AfterSequenceId1 == nil then
					local v1 = nil
					
					for _, sessionSyncEvent in SessionSyncEvents do
						local SequenceId = sessionSyncEvent.sequenceId
						
						if typeof(SequenceId) == "number" and (v1 == nil or SequenceId < v1) then
							v1 = SequenceId
						end
					end
					AfterSequenceId1 = v1
				end
			end
			if AfterSequenceId1 == nil then
				if SessionSyncMaxSequenceId >= 0 and SessionSyncMaxSequenceId <= 200 then
					for i1 = 0, SessionSyncMaxSequenceId do
						NoteProcessedSequenceNumberFunction(i1)
					end
					return
				else
					NoteProcessedSequenceNumberFunction(SessionSyncMaxSequenceId)
				end
			else
				local AfterSequenceId2: number = AfterSequenceId1
				
				if AfterSequenceId2 < SessionSyncMaxSequenceId and SessionSyncMaxSequenceId - AfterSequenceId2 <= 200 then
					for i = AfterSequenceId2 + 1, SessionSyncMaxSequenceId do
						NoteProcessedSequenceNumberFunction(i)
					end
					return
				end
			end
		end
		
		local function pollSessionWithSync(CasSessionId, p3, AfterSequenceId, AfterSequenceId1, OnDroppedChatMessage, Callback, Both, PriorSequenceId)
			-- upvalues: p1 (copy), ConstantsModule (upval), HistoryPageUtilsModule (upval), AcpProtocolModule (upval), reportDroppedSequenceIds (copy), noteUnmappedSequences (copy)
			local SessionSyncFunction = p1.deps.sessionSync
			
			if SessionSyncFunction == nil or Callback() then
				return false, AfterSequenceId1, false
			end
			local Flag = false
			local AfterSequenceId2 = AfterSequenceId1
			local PageToken = nil
			local Count = 0
			local Largest = math.max(1, ConstantsModule.getMaxReconciliationHistoryPages())
			local SessionSyncResult = nil
			local AwaitRequestStateResult = nil
			while Count < Largest do
				if Callback() then
					return Flag, AfterSequenceId2, false
				end
				Count += 1
				local AfterSequenceId3 = AfterSequenceId2
				SessionSyncResult = SessionSyncFunction(CasSessionId, {
					afterSequenceId = AfterSequenceId1,
					pageToken = PageToken
				})
				AwaitRequestStateResult = HistoryPageUtilsModule.awaitRequestState(SessionSyncResult.state, os.clock() + p1.rpcTimeoutSeconds)
				
				if AwaitRequestStateResult.status == "pending" then
					SessionSyncResult.dispose()
					
					return Flag, AfterSequenceId2, false
				end
				if Callback() then
					return Flag, AfterSequenceId2, false
				end
				if AwaitRequestStateResult.status ~= "succeeded" then
					return Flag, AfterSequenceId2, AwaitRequestStateResult.errorCode == AcpProtocolModule.ErrorCodes.MethodNotFound
				end
				local SessionSyncEvents = HistoryPageUtilsModule.getSessionSyncEvents(AwaitRequestStateResult.result)
				
				if #SessionSyncEvents > 0 then
					p1.mergeHistoryPage(SessionSyncEvents, p1.getNextHistoryPageToken())
					local IngestSessionHistoryResult = p1.deps.ingestSessionHistory(CasSessionId, SessionSyncEvents, AfterSequenceId)
					reportDroppedSequenceIds(IngestSessionHistoryResult, OnDroppedChatMessage, Both, PriorSequenceId)
					
					if #IngestSessionHistoryResult > 0 then
						Flag = true
					end
				end
				local SessionSyncMaxSequenceId = HistoryPageUtilsModule.getSessionSyncMaxSequenceId(AwaitRequestStateResult.result) or HistoryPageUtilsModule.getMaxHistorySequenceId(SessionSyncEvents)
				
				if SessionSyncMaxSequenceId ~= nil then
					if AfterSequenceId2 == nil or AfterSequenceId2 < SessionSyncMaxSequenceId then
						AfterSequenceId2 = SessionSyncMaxSequenceId
					end
					if p1.noteObservedSequenceId ~= nil then
						p1.noteObservedSequenceId(SessionSyncMaxSequenceId)
					end
					noteUnmappedSequences(p3, AfterSequenceId3, SessionSyncMaxSequenceId, SessionSyncEvents)
				end
				if Callback() then
					return Flag, AfterSequenceId2, false
				end
				local SessionSyncNextPageToken = HistoryPageUtilsModule.getSessionSyncNextPageToken(AwaitRequestStateResult.result)
				
				if AwaitRequestStateResult.result == nil or AwaitRequestStateResult.result.hasMore ~= true or SessionSyncNextPageToken == nil then break end
				PageToken = SessionSyncNextPageToken
			end
			return Flag, AfterSequenceId2, false
		end
		
		local function startPollingTurnFromHistory(CasSessionId, ActiveTurnHandle, p4)
			-- upvalues: HistoryPageUtilsModule (upval), ConstantsModule (upval), p1 (copy), FFlagCreatorAgentChatUseSessionSyncModule (upval), FFlagBuildExperienceHistoryPollTelemetry (upval), pollSessionWithSync (copy), pollSessionHistory (copy), OnToolResultSubmittedForTurns (copy)
			local P22 = p4 or {}
			local ResolveNonNegativeNumberResult = HistoryPageUtilsModule.resolveNonNegativeNumber(P22.rtnIdleFallbackSeconds, ConstantsModule.getRtnIdleFallbackSeconds())
			local ResolveNonNegativeNumberResult1 = HistoryPageUtilsModule.resolveNonNegativeNumber(P22.rtnSequenceGapFallbackSeconds, ConstantsModule.getRtnSequenceGapFallbackSeconds())
			local ResolvePositiveNumberResult = HistoryPageUtilsModule.resolvePositiveNumber(P22.pollMinIntervalSeconds, ConstantsModule.getPollMinIntervalSeconds())
			local ResolvePositiveNumberResult1 = HistoryPageUtilsModule.resolvePositiveNumber(P22.pollMaxIntervalSeconds, ConstantsModule.getPollMaxIntervalSeconds())
			
			if ResolvePositiveNumberResult1 < ResolvePositiveNumberResult then
				ResolvePositiveNumberResult1 = ResolvePositiveNumberResult
			end
			local AfterSequenceId = P22.afterSequenceId
			
			if AfterSequenceId ~= nil and ActiveTurnHandle.setHistoryBoundary ~= nil then
				ActiveTurnHandle.setHistoryBoundary(AfterSequenceId)
			end
			local NoteProcessedSequenceNumberFunction: (any) -> () = ActiveTurnHandle.noteProcessedSequenceNumber
			
			if AfterSequenceId ~= nil and NoteProcessedSequenceNumberFunction ~= nil then
				NoteProcessedSequenceNumberFunction(AfterSequenceId)
			end
			local Flag = false
			local Flag1 = false
			local Flag2 = false
			local v2 = false
			local Flag3 = false
			local Smallest = ResolvePositiveNumberResult
			local ClockTime = os.clock()
			local Flag4 = false
			local Count = 0
			local Count1 = 0
			local Count2 = 0
			local AfterSequenceId1 = AfterSequenceId
			local Flag5 = false
			
			local function shouldStopPolling()
				-- upvalues: Flag (ref), ActiveTurnHandle (copy), p1 (upval), CasSessionId (copy)
				return Flag or (ActiveTurnHandle.state(false).isDone or (p1.getCasSessionId() ~= CasSessionId or ActiveTurnHandle.isCurrentOwner ~= nil and not ActiveTurnHandle.isCurrentOwner()))
			end
			
			local function _()
				-- upvalues: FFlagCreatorAgentChatUseSessionSyncModule (upval), ActiveTurnHandle (copy)
				return FFlagCreatorAgentChatUseSessionSyncModule and (ActiveTurnHandle.isWaitingOnClient ~= nil and ActiveTurnHandle.isWaitingOnClient())
			end
			
			local Callback = nil
			
			local _ = function()
				-- upvalues: Flag1 (ref), Smallest (ref), ResolvePositiveNumberResult (copy), Count2 (ref)
				if Flag1 then
					Flag1 = false
					Smallest = ResolvePositiveNumberResult
					Count2 += 1
					
					return
				end
			end
			
			local _ = function()
				-- upvalues: Flag1 (ref), Flag (ref), ActiveTurnHandle (copy), p1 (upval), CasSessionId (copy), Smallest (ref), ResolvePositiveNumberResult (copy), Callback (ref)
				if not Flag1 and (not Flag and (not ActiveTurnHandle.state(false).isDone and (p1.getCasSessionId() == CasSessionId and (ActiveTurnHandle.isCurrentOwner == nil or ActiveTurnHandle.isCurrentOwner())))) then
					Flag1 = true
					Smallest = ResolvePositiveNumberResult
					Callback(0)
					
					return
				end
			end
			
			local _ = function()
				-- upvalues: Flag (ref), ActiveTurnHandle (copy), p1 (upval), CasSessionId (copy), Flag1 (ref), Smallest (ref), ResolvePositiveNumberResult (copy), Count2 (ref), Flag3 (ref), Callback (ref), Flag2 (ref), FFlagCreatorAgentChatUseSessionSyncModule (upval)
				if Flag or (ActiveTurnHandle.state(false).isDone or (p1.getCasSessionId() ~= CasSessionId or ActiveTurnHandle.isCurrentOwner ~= nil and not ActiveTurnHandle.isCurrentOwner())) then
					if Flag1 then
						Flag1 = false
						Smallest = ResolvePositiveNumberResult
						Count2 += 1
						
						return
					end
					return
				elseif Flag3 then
					if not Flag1 then
						if not Flag and (not ActiveTurnHandle.state(false).isDone and (p1.getCasSessionId() == CasSessionId and (ActiveTurnHandle.isCurrentOwner == nil or ActiveTurnHandle.isCurrentOwner()))) then
							Flag1 = true
							Smallest = ResolvePositiveNumberResult
							Callback(0)
							
							return
						end
						return
					end
				elseif Flag2 and (not FFlagCreatorAgentChatUseSessionSyncModule or (ActiveTurnHandle.isWaitingOnClient == nil or not ActiveTurnHandle.isWaitingOnClient())) then
					if not Flag1 then
						if not Flag and (not ActiveTurnHandle.state(false).isDone and (p1.getCasSessionId() == CasSessionId and (ActiveTurnHandle.isCurrentOwner == nil or ActiveTurnHandle.isCurrentOwner()))) then
							Flag1 = true
							Smallest = ResolvePositiveNumberResult
							Callback(0)
							
							return
						end
						return
					end
				elseif not Flag1 then return end
				Flag1 = false
				Smallest = ResolvePositiveNumberResult
				Count2 += 1
			end
			
			local function refreshSequenceGapState()
				-- upvalues: ActiveTurnHandle (copy), v2 (ref), Flag3 (ref), Count1 (ref), ResolveNonNegativeNumberResult1 (copy), Flag (ref), p1 (upval), CasSessionId (copy), Flag1 (ref), Smallest (ref), ResolvePositiveNumberResult (copy), Count2 (ref), Callback (ref), Flag2 (ref), FFlagCreatorAgentChatUseSessionSyncModule (upval)
				local HasSequenceGapFunction = ActiveTurnHandle.hasSequenceGap
				local HasSequenceGap = HasSequenceGapFunction ~= nil and HasSequenceGapFunction()
				
				if HasSequenceGap == v2 then return end
				v2 = HasSequenceGap
				Flag3 = false
				Count1 += 1
				local Count: number = Count1
				
				if HasSequenceGap then
					task.delay(ResolveNonNegativeNumberResult1, function()
						-- upvalues: Count (copy), Count1 (upval), Flag (upval), ActiveTurnHandle (upval), p1 (upval), CasSessionId (upval), v2 (upval), Flag3 (upval), Flag1 (upval), Smallest (upval), ResolvePositiveNumberResult (upval), Count2 (upval), Callback (upval), Flag2 (upval), FFlagCreatorAgentChatUseSessionSyncModule (upval)
						if Count ~= Count1 or (Flag or (ActiveTurnHandle.state(false).isDone or (p1.getCasSessionId() ~= CasSessionId or ActiveTurnHandle.isCurrentOwner ~= nil and not ActiveTurnHandle.isCurrentOwner())) or not v2) then return end
						Flag3 = true
						
						if Flag or (ActiveTurnHandle.state(false).isDone or (p1.getCasSessionId() ~= CasSessionId or ActiveTurnHandle.isCurrentOwner ~= nil and not ActiveTurnHandle.isCurrentOwner())) then
							if Flag1 then
								Flag1 = false
								Smallest = ResolvePositiveNumberResult
								Count2 += 1
								
								return
							end
							return
						elseif Flag3 then
							if not Flag1 then
								if not Flag and (not ActiveTurnHandle.state(false).isDone and (p1.getCasSessionId() == CasSessionId and (ActiveTurnHandle.isCurrentOwner == nil or ActiveTurnHandle.isCurrentOwner()))) then
									Flag1 = true
									Smallest = ResolvePositiveNumberResult
									Callback(0)
									
									return
								end
								return
							end
						elseif Flag2 and (not FFlagCreatorAgentChatUseSessionSyncModule or (ActiveTurnHandle.isWaitingOnClient == nil or not ActiveTurnHandle.isWaitingOnClient())) then
							if not Flag1 then
								if not Flag and (not ActiveTurnHandle.state(false).isDone and (p1.getCasSessionId() == CasSessionId and (ActiveTurnHandle.isCurrentOwner == nil or ActiveTurnHandle.isCurrentOwner()))) then
									Flag1 = true
									Smallest = ResolvePositiveNumberResult
									Callback(0)
									
									return
								end
								return
							end
						elseif not Flag1 then return end
						Flag1 = false
						Smallest = ResolvePositiveNumberResult
						Count2 += 1
					end)
				end
				if Flag or (ActiveTurnHandle.state(false).isDone or (p1.getCasSessionId() ~= CasSessionId or ActiveTurnHandle.isCurrentOwner ~= nil and not ActiveTurnHandle.isCurrentOwner())) then
					if Flag1 then
						Flag1 = false
						Smallest = ResolvePositiveNumberResult
						Count2 += 1
						
						return
					end
					return
				elseif Flag3 then
					if not Flag1 then
						if not Flag and (not ActiveTurnHandle.state(false).isDone and (p1.getCasSessionId() == CasSessionId and (ActiveTurnHandle.isCurrentOwner == nil or ActiveTurnHandle.isCurrentOwner()))) then
							Flag1 = true
							Smallest = ResolvePositiveNumberResult
							Callback(0)
							
							return
						end
						return
					end
				elseif Flag2 and (not FFlagCreatorAgentChatUseSessionSyncModule or (ActiveTurnHandle.isWaitingOnClient == nil or not ActiveTurnHandle.isWaitingOnClient())) then
					if not Flag1 then
						if not Flag and (not ActiveTurnHandle.state(false).isDone and (p1.getCasSessionId() == CasSessionId and (ActiveTurnHandle.isCurrentOwner == nil or ActiveTurnHandle.isCurrentOwner()))) then
							Flag1 = true
							Smallest = ResolvePositiveNumberResult
							Callback(0)
							
							return
						end
						return
					end
				elseif not Flag1 then return end
				Flag1 = false
				Smallest = ResolvePositiveNumberResult
				Count2 += 1
			end
			
			local _ = nil
			
			local function v60(Delay)
				-- upvalues: Flag4 (ref), Count (ref), Flag (ref), ActiveTurnHandle (copy), p1 (upval), CasSessionId (copy), ResolveNonNegativeNumberResult (copy), ClockTime (ref), v60 (ref), Flag2 (ref), Flag1 (ref), Smallest (ref), ResolvePositiveNumberResult (copy), Count2 (ref), Flag3 (ref), Callback (ref), FFlagCreatorAgentChatUseSessionSyncModule (upval)
				if not Flag4 then
					Flag4 = true
					local Count1 = Count
					task.delay(Delay, function()
						-- upvalues: Flag4 (upval), Count1 (copy), Count (upval), Flag (upval), ActiveTurnHandle (upval), p1 (upval), CasSessionId (upval), ResolveNonNegativeNumberResult (upval), ClockTime (upval), v60 (upval), Flag2 (upval), Flag1 (upval), Smallest (upval), ResolvePositiveNumberResult (upval), Count2 (upval), Flag3 (upval), Callback (upval), FFlagCreatorAgentChatUseSessionSyncModule (upval)
						Flag4 = false
						
						if Count1 ~= Count or (Flag or (ActiveTurnHandle.state(false).isDone or (p1.getCasSessionId() ~= CasSessionId or ActiveTurnHandle.isCurrentOwner ~= nil and not ActiveTurnHandle.isCurrentOwner()))) then return end
						local ResolveNonNegativeNumberResultDelta = ResolveNonNegativeNumberResult - (os.clock() - ClockTime)
						
						if ResolveNonNegativeNumberResultDelta > 0 then
							v60(ResolveNonNegativeNumberResultDelta)
							
							return
						end
						Flag2 = true
						
						if Flag or (ActiveTurnHandle.state(false).isDone or (p1.getCasSessionId() ~= CasSessionId or ActiveTurnHandle.isCurrentOwner ~= nil and not ActiveTurnHandle.isCurrentOwner())) then
							if Flag1 then
								Flag1 = false
								Smallest = ResolvePositiveNumberResult
								Count2 += 1
								
								return
							end
							return
						elseif Flag3 then
							if not Flag1 then
								if not Flag and (not ActiveTurnHandle.state(false).isDone and (p1.getCasSessionId() == CasSessionId and (ActiveTurnHandle.isCurrentOwner == nil or ActiveTurnHandle.isCurrentOwner()))) then
									Flag1 = true
									Smallest = ResolvePositiveNumberResult
									Callback(0)
									
									return
								end
								return
							end
						elseif Flag2 and (not FFlagCreatorAgentChatUseSessionSyncModule or (ActiveTurnHandle.isWaitingOnClient == nil or not ActiveTurnHandle.isWaitingOnClient())) then
							if not Flag1 then
								if not Flag and (not ActiveTurnHandle.state(false).isDone and (p1.getCasSessionId() == CasSessionId and (ActiveTurnHandle.isCurrentOwner == nil or ActiveTurnHandle.isCurrentOwner()))) then
									Flag1 = true
									Smallest = ResolvePositiveNumberResult
									Callback(0)
									
									return
								end
								return
							end
						elseif not Flag1 then return end
						Flag1 = false
						Smallest = ResolvePositiveNumberResult
						Count2 += 1
					end)
					
					return
				end
			end
			
			local _ = function()
				-- upvalues: ClockTime (ref), Flag2 (ref), Flag (ref), ActiveTurnHandle (copy), p1 (upval), CasSessionId (copy), Flag1 (ref), Smallest (ref), ResolvePositiveNumberResult (copy), Count2 (ref), Flag3 (ref), Callback (ref), FFlagCreatorAgentChatUseSessionSyncModule (upval), v60 (ref), ResolveNonNegativeNumberResult (copy)
				ClockTime = os.clock()
				Flag2 = false
				
				if Flag or (ActiveTurnHandle.state(false).isDone or (p1.getCasSessionId() ~= CasSessionId or ActiveTurnHandle.isCurrentOwner ~= nil and not ActiveTurnHandle.isCurrentOwner())) then
					if Flag1 then
						Flag1 = false
						Smallest = ResolvePositiveNumberResult
						Count2 += 1
					end
				elseif Flag3 then
					if not Flag1 and (not Flag and (not ActiveTurnHandle.state(false).isDone and (p1.getCasSessionId() == CasSessionId and (ActiveTurnHandle.isCurrentOwner == nil or ActiveTurnHandle.isCurrentOwner())))) then
						Flag1 = true
						Smallest = ResolvePositiveNumberResult
						Callback(0)
					end
				elseif Flag2 and (not FFlagCreatorAgentChatUseSessionSyncModule or (ActiveTurnHandle.isWaitingOnClient == nil or not ActiveTurnHandle.isWaitingOnClient())) then
					if not Flag1 and (not Flag and (not ActiveTurnHandle.state(false).isDone and (p1.getCasSessionId() == CasSessionId and (ActiveTurnHandle.isCurrentOwner == nil or ActiveTurnHandle.isCurrentOwner())))) then
						Flag1 = true
						Smallest = ResolvePositiveNumberResult
						Callback(0)
					end
				elseif Flag1 then
					Flag1 = false
					Smallest = ResolvePositiveNumberResult
					Count2 += 1
				end
				v60(ResolveNonNegativeNumberResult)
			end
			
			Callback = function(Delay)
				-- upvalues: Count2 (ref), Flag1 (ref), Flag (ref), ActiveTurnHandle (copy), p1 (upval), CasSessionId (copy), FFlagBuildExperienceHistoryPollTelemetry (upval), Flag2 (ref), Flag3 (ref), FFlagCreatorAgentChatUseSessionSyncModule (upval), Flag5 (ref), AfterSequenceId1 (ref), pollSessionWithSync (upval), AfterSequenceId (copy), P22 (copy), shouldStopPolling (copy), pollSessionHistory (upval), Smallest (ref), ResolvePositiveNumberResult (copy), refreshSequenceGapState (copy), Callback (ref), ResolvePositiveNumberResult1 (ref), ConstantsModule (upval)
				Count2 += 1
				local Count: number = Count2
				task.delay(Delay, function()
					-- upvalues: Count (copy), Count2 (upval), Flag1 (upval), Flag (upval), ActiveTurnHandle (upval), p1 (upval), CasSessionId (upval), FFlagBuildExperienceHistoryPollTelemetry (upval), Flag2 (upval), Flag3 (upval), FFlagCreatorAgentChatUseSessionSyncModule (upval), Flag5 (upval), AfterSequenceId1 (upval), pollSessionWithSync (upval), AfterSequenceId (upval), P22 (upval), shouldStopPolling (upval), pollSessionHistory (upval), Smallest (upval), ResolvePositiveNumberResult (upval), refreshSequenceGapState (upval), Callback (upval), ResolvePositiveNumberResult1 (upval), ConstantsModule (upval)
					if Count ~= Count2 or not Flag1 or (Flag or (ActiveTurnHandle.state(false).isDone or (p1.getCasSessionId() ~= CasSessionId or ActiveTurnHandle.isCurrentOwner ~= nil and not ActiveTurnHandle.isCurrentOwner()))) then return end
					local Both: string? = nil
					local v3 = nil
					
					if FFlagBuildExperienceHistoryPollTelemetry then
						Both = if Flag2 and Flag3 then "both" elseif Flag3 then "sequence_gap" else "rtn_idle"
						local GetLatestProcessedSequenceNumberFunction = ActiveTurnHandle.getLatestProcessedSequenceNumber
						v3 = if GetLatestProcessedSequenceNumberFunction == nil then nil else GetLatestProcessedSequenceNumberFunction()
					end
					local PollSessionHistoryResult = nil
					if FFlagCreatorAgentChatUseSessionSyncModule and p1.deps.sessionSync ~= nil and not Flag5 then
						local AfterSequenceId2 = AfterSequenceId1
						local GetContiguousProcessedSequenceNumberFunction = ActiveTurnHandle.getContiguousProcessedSequenceNumber
						
						if GetContiguousProcessedSequenceNumberFunction ~= nil then
							local ContiguousProcessedSequenceNumber = GetContiguousProcessedSequenceNumberFunction()
							local HasSequenceGap = ActiveTurnHandle.hasSequenceGap ~= nil and ActiveTurnHandle.hasSequenceGap()
							
							if ContiguousProcessedSequenceNumber ~= nil then
								if HasSequenceGap then
									AfterSequenceId2 = ContiguousProcessedSequenceNumber
								elseif AfterSequenceId2 == nil or AfterSequenceId2 < ContiguousProcessedSequenceNumber then
									AfterSequenceId2 = ContiguousProcessedSequenceNumber
								end
							end
						end
						local PollSessionWithSyncResult2, PollSessionWithSyncResult3
						PollSessionHistoryResult, PollSessionWithSyncResult2, PollSessionWithSyncResult3 = pollSessionWithSync(CasSessionId, ActiveTurnHandle, AfterSequenceId, AfterSequenceId2, P22.onDroppedChatMessage, shouldStopPolling, Both, v3)
						
						if PollSessionWithSyncResult2 ~= nil and (AfterSequenceId1 == nil or AfterSequenceId1 < PollSessionWithSyncResult2) then
							AfterSequenceId1 = PollSessionWithSyncResult2
						end
						if PollSessionWithSyncResult3 then
							Flag5 = true
							PollSessionHistoryResult = pollSessionHistory(CasSessionId, AfterSequenceId, P22.onDroppedChatMessage, shouldStopPolling, Both, v3)
						end
					else
						PollSessionHistoryResult = pollSessionHistory(CasSessionId, AfterSequenceId, P22.onDroppedChatMessage, shouldStopPolling, Both, v3)
					end
					if not Flag and (not ActiveTurnHandle.state(false).isDone and (p1.getCasSessionId() == CasSessionId and (ActiveTurnHandle.isCurrentOwner == nil or ActiveTurnHandle.isCurrentOwner()))) then
						refreshSequenceGapState()
						
						if Flag or (ActiveTurnHandle.state(false).isDone or (p1.getCasSessionId() ~= CasSessionId or ActiveTurnHandle.isCurrentOwner ~= nil and not ActiveTurnHandle.isCurrentOwner())) then
							if Flag1 then
								Flag1 = false
								Smallest = ResolvePositiveNumberResult
								Count2 += 1
							end
						elseif Flag3 then
							if not Flag1 and (not Flag and (not ActiveTurnHandle.state(false).isDone and (p1.getCasSessionId() == CasSessionId and (ActiveTurnHandle.isCurrentOwner == nil or ActiveTurnHandle.isCurrentOwner())))) then
								Flag1 = true
								Smallest = ResolvePositiveNumberResult
								Callback(0)
							end
						elseif Flag2 and (not FFlagCreatorAgentChatUseSessionSyncModule or (ActiveTurnHandle.isWaitingOnClient == nil or not ActiveTurnHandle.isWaitingOnClient())) then
							if not Flag1 and (not Flag and (not ActiveTurnHandle.state(false).isDone and (p1.getCasSessionId() == CasSessionId and (ActiveTurnHandle.isCurrentOwner == nil or ActiveTurnHandle.isCurrentOwner())))) then
								Flag1 = true
								Smallest = ResolvePositiveNumberResult
								Callback(0)
							end
						elseif Flag1 then
							Flag1 = false
							Smallest = ResolvePositiveNumberResult
							Count2 += 1
						end
						if not Flag1 then return end
						if PollSessionHistoryResult then
							Smallest = ResolvePositiveNumberResult
						else
							Smallest = math.min(ResolvePositiveNumberResult1, Smallest * ConstantsModule.getPollBackoffMultiplier())
						end
						Callback(Smallest)
						
						return
					elseif Flag1 then
						Flag1 = false
						Smallest = ResolvePositiveNumberResult
						Count2 += 1
						
						return
					else
					end
				end)
			end
			
			local OnNotificationResult = ActiveTurnHandle.onNotification(function()
				-- upvalues: ClockTime (ref), Flag2 (ref), Flag (ref), ActiveTurnHandle (copy), p1 (upval), CasSessionId (copy), Flag1 (ref), Smallest (ref), ResolvePositiveNumberResult (copy), Count2 (ref), Flag3 (ref), Callback (ref), FFlagCreatorAgentChatUseSessionSyncModule (upval), v60 (ref), ResolveNonNegativeNumberResult (copy), refreshSequenceGapState (copy)
				ClockTime = os.clock()
				Flag2 = false
				
				if Flag or (ActiveTurnHandle.state(false).isDone or (p1.getCasSessionId() ~= CasSessionId or ActiveTurnHandle.isCurrentOwner ~= nil and not ActiveTurnHandle.isCurrentOwner())) then
					if Flag1 then
						Flag1 = false
						Smallest = ResolvePositiveNumberResult
						Count2 += 1
					end
				elseif Flag3 then
					if not Flag1 and (not Flag and (not ActiveTurnHandle.state(false).isDone and (p1.getCasSessionId() == CasSessionId and (ActiveTurnHandle.isCurrentOwner == nil or ActiveTurnHandle.isCurrentOwner())))) then
						Flag1 = true
						Smallest = ResolvePositiveNumberResult
						Callback(0)
					end
				elseif Flag2 and (not FFlagCreatorAgentChatUseSessionSyncModule or (ActiveTurnHandle.isWaitingOnClient == nil or not ActiveTurnHandle.isWaitingOnClient())) then
					if not Flag1 and (not Flag and (not ActiveTurnHandle.state(false).isDone and (p1.getCasSessionId() == CasSessionId and (ActiveTurnHandle.isCurrentOwner == nil or ActiveTurnHandle.isCurrentOwner())))) then
						Flag1 = true
						Smallest = ResolvePositiveNumberResult
						Callback(0)
					end
				elseif Flag1 then
					Flag1 = false
					Smallest = ResolvePositiveNumberResult
					Count2 += 1
				end
				v60(ResolveNonNegativeNumberResult)
				refreshSequenceGapState()
			end)
			
			local function onToolResultSubmittedForTurn()
				-- upvalues: Flag (ref), ActiveTurnHandle (copy), p1 (upval), CasSessionId (copy), ClockTime (ref), Flag2 (ref), Flag1 (ref), Smallest (ref), ResolvePositiveNumberResult (copy), Count2 (ref), Flag3 (ref), Callback (ref), FFlagCreatorAgentChatUseSessionSyncModule (upval), v60 (ref), ResolveNonNegativeNumberResult (copy), refreshSequenceGapState (copy)
				if Flag or (ActiveTurnHandle.state(false).isDone or (p1.getCasSessionId() ~= CasSessionId or ActiveTurnHandle.isCurrentOwner ~= nil and not ActiveTurnHandle.isCurrentOwner())) then return end
				ClockTime = os.clock()
				Flag2 = false
				
				if Flag or (ActiveTurnHandle.state(false).isDone or (p1.getCasSessionId() ~= CasSessionId or ActiveTurnHandle.isCurrentOwner ~= nil and not ActiveTurnHandle.isCurrentOwner())) then
					if Flag1 then
						Flag1 = false
						Smallest = ResolvePositiveNumberResult
						Count2 += 1
					end
				elseif Flag3 then
					if not Flag1 and (not Flag and (not ActiveTurnHandle.state(false).isDone and (p1.getCasSessionId() == CasSessionId and (ActiveTurnHandle.isCurrentOwner == nil or ActiveTurnHandle.isCurrentOwner())))) then
						Flag1 = true
						Smallest = ResolvePositiveNumberResult
						Callback(0)
					end
				elseif Flag2 and (not FFlagCreatorAgentChatUseSessionSyncModule or (ActiveTurnHandle.isWaitingOnClient == nil or not ActiveTurnHandle.isWaitingOnClient())) then
					if not Flag1 and (not Flag and (not ActiveTurnHandle.state(false).isDone and (p1.getCasSessionId() == CasSessionId and (ActiveTurnHandle.isCurrentOwner == nil or ActiveTurnHandle.isCurrentOwner())))) then
						Flag1 = true
						Smallest = ResolvePositiveNumberResult
						Callback(0)
					end
				elseif Flag1 then
					Flag1 = false
					Smallest = ResolvePositiveNumberResult
					Count2 += 1
				end
				v60(ResolveNonNegativeNumberResult)
				refreshSequenceGapState()
			end
			
			if FFlagCreatorAgentChatUseSessionSyncModule then
				OnToolResultSubmittedForTurns[CasSessionId] = onToolResultSubmittedForTurn
			end
			refreshSequenceGapState()
			ClockTime = os.clock()
			Flag2 = false
			
			if Flag or (ActiveTurnHandle.state(false).isDone or (p1.getCasSessionId() ~= CasSessionId or ActiveTurnHandle.isCurrentOwner ~= nil and not ActiveTurnHandle.isCurrentOwner())) then
				if Flag1 then
					Flag1 = false
					Smallest = ResolvePositiveNumberResult
					Count2 += 1
				end
			elseif Flag3 then
				if not Flag1 and (not Flag and (not ActiveTurnHandle.state(false).isDone and (p1.getCasSessionId() == CasSessionId and (ActiveTurnHandle.isCurrentOwner == nil or ActiveTurnHandle.isCurrentOwner())))) then
					Flag1 = true
					Smallest = ResolvePositiveNumberResult
					Callback(0)
				end
			elseif Flag2 and (not FFlagCreatorAgentChatUseSessionSyncModule or (ActiveTurnHandle.isWaitingOnClient == nil or not ActiveTurnHandle.isWaitingOnClient())) then
				if not Flag1 and (not Flag and (not ActiveTurnHandle.state(false).isDone and (p1.getCasSessionId() == CasSessionId and (ActiveTurnHandle.isCurrentOwner == nil or ActiveTurnHandle.isCurrentOwner())))) then
					Flag1 = true
					Smallest = ResolvePositiveNumberResult
					Callback(0)
				end
			elseif Flag1 then
				Flag1 = false
				Smallest = ResolvePositiveNumberResult
				Count2 += 1
			end
			v60(ResolveNonNegativeNumberResult)
			
			return function()
				-- upvalues: Flag (ref), Count (ref), Count1 (ref), Count2 (ref), OnToolResultSubmittedForTurns (upval), CasSessionId (copy), onToolResultSubmittedForTurn (copy), OnNotificationResult (copy)
				Flag = true
				Count += 1
				Count1 += 1
				Count2 += 1
				
				if OnToolResultSubmittedForTurns[CasSessionId] == onToolResultSubmittedForTurn then
					OnToolResultSubmittedForTurns[CasSessionId] = nil
				end
				OnNotificationResult()
			end
		end
		
		return {
			startPollingTurnFromHistory = startPollingTurnFromHistory,
			startPollingActiveTurn = function(CasSessionId, p4)
				-- upvalues: p1 (copy), startPollingTurnFromHistory (copy)
				local ActiveTurnHandle = p1.deps.getActiveTurnHandle(CasSessionId)
				
				return if ActiveTurnHandle == nil then function() end else startPollingTurnFromHistory(CasSessionId, ActiveTurnHandle, p4)
			end,
			onToolResultSubmitted = function(p4)
				-- upvalues: OnToolResultSubmittedForTurns (copy)
				local OnToolResultSubmittedForTurn: () -> () = OnToolResultSubmittedForTurns[p4]
				
				if OnToolResultSubmittedForTurn ~= nil then
					OnToolResultSubmittedForTurn()
				end
			end
		}
	end
}