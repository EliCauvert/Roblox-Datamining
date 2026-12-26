-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 13.8ms ]]

local SharedFlagsModule = require(script:FindFirstAncestor("DataHydration").Parent.SharedFlags)
local _ = require(script.Parent.Parent.types)
local ConstantsModule = require(script.Parent.constants)
local HistoryPageUtilsModule = require(script.Parent.historyPageUtils)
local _ = require(script.Parent.sessionDeps)
local FFlagBuildExperienceHistoryPollTelemetry = SharedFlagsModule.FFlagBuildExperienceHistoryPollTelemetry

return {
	createHistoryPolling = function(p1, Callback)
		-- upvalues: HistoryPageUtilsModule (copy), ConstantsModule (copy), FFlagBuildExperienceHistoryPollTelemetry (copy)
		local function pollSessionHistory(CasSessionId, AfterSequenceId, Callback2: (any, any) -> (), Callback1, PollTrigger, PriorSequenceId): boolean
			-- upvalues: Callback (copy), p1 (copy), HistoryPageUtilsModule (upval)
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
			end
			if Callback1() then
				return false
			end
			p1.mergeHistoryPage(SessionLoadHistory, p1.getNextHistoryPageToken())
			local IngestSessionHistoryResult = p1.deps.ingestSessionHistory(CasSessionId, SessionLoadHistory, AfterSequenceId)
			
			if Callback2 ~= nil then
				local Data = if PollTrigger == nil then nil else {
					pollTrigger = PollTrigger,
					appliedFromThisPoll = #IngestSessionHistoryResult,
					priorSequenceId = PriorSequenceId
				}
				
				for _, Value in IngestSessionHistoryResult do
					Callback2(Value, Data)
				end
			end
			return not Callback1() and #IngestSessionHistoryResult > 0
		end
		
		local function startPollingTurnFromHistory(CasSessionId, ActiveTurnHandle, p2)
			-- upvalues: HistoryPageUtilsModule (upval), ConstantsModule (upval), p1 (copy), FFlagBuildExperienceHistoryPollTelemetry (upval), pollSessionHistory (copy)
			local p3 = p2 or {}
			local ResolveNonNegativeNumberResult = HistoryPageUtilsModule.resolveNonNegativeNumber(p3.rtnIdleFallbackSeconds, ConstantsModule.getRtnIdleFallbackSeconds())
			local ResolveNonNegativeNumberResult1 = HistoryPageUtilsModule.resolveNonNegativeNumber(p3.rtnSequenceGapFallbackSeconds, ConstantsModule.getRtnSequenceGapFallbackSeconds())
			local ResolvePositiveNumberResult = HistoryPageUtilsModule.resolvePositiveNumber(p3.pollMinIntervalSeconds, ConstantsModule.getPollMinIntervalSeconds())
			local ResolvePositiveNumberResult1 = HistoryPageUtilsModule.resolvePositiveNumber(p3.pollMaxIntervalSeconds, ConstantsModule.getPollMaxIntervalSeconds())
			
			if ResolvePositiveNumberResult1 < ResolvePositiveNumberResult then
				ResolvePositiveNumberResult1 = ResolvePositiveNumberResult
			end
			local AfterSequenceId = p3.afterSequenceId
			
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
			local v1 = false
			local Flag3 = false
			local Smallest = ResolvePositiveNumberResult
			local ClockTime = os.clock()
			local Flag4 = false
			local Count = 0
			local Count1 = 0
			local Count2 = 0
			
			local function shouldStopPolling() --[[ Line: 136 | Recovered 11 calls inlined by the compiler ]]
				-- upvalues: Flag (ref), ActiveTurnHandle (copy), p1 (upval), CasSessionId (copy)
				return Flag or (ActiveTurnHandle.state(false).isDone or (p1.getCasSessionId() ~= CasSessionId or ActiveTurnHandle.isCurrentOwner ~= nil and not ActiveTurnHandle.isCurrentOwner()))
			end
			
			local Callback = nil
			
			local function stopPolling() --[[ Line: 145 | Recovered 8 calls inlined by the compiler ]]
				-- upvalues: Flag1 (ref), Smallest (ref), ResolvePositiveNumberResult (copy), Count2 (ref)
				if Flag1 then
					Flag1 = false
					Smallest = ResolvePositiveNumberResult
					Count2 += 1
				end
			end
			
			local function startPolling() --[[ Line: 154 | Recovered 4 calls inlined by the compiler ]]
				-- upvalues: Flag1 (ref), Flag (ref), ActiveTurnHandle (copy), p1 (upval), CasSessionId (copy), Smallest (ref), ResolvePositiveNumberResult (copy), Callback (ref)
				if not Flag1 and (not Flag and (not ActiveTurnHandle.state(false).isDone and (p1.getCasSessionId() == CasSessionId and (ActiveTurnHandle.isCurrentOwner == nil or ActiveTurnHandle.isCurrentOwner())))) then
					Flag1 = true
					Smallest = ResolvePositiveNumberResult
					Callback(0)
				end
			end
			
			local function updatePollingState()
				-- upvalues: Flag (ref), ActiveTurnHandle (copy), p1 (upval), CasSessionId (copy), Flag1 (ref), Smallest (ref), ResolvePositiveNumberResult (copy), Count2 (ref), Flag2 (ref), Flag3 (ref), Callback (ref), shouldStopPolling (copy)
				if shouldStopPolling() then
					if Flag1 then
						Flag1 = false
						Smallest = ResolvePositiveNumberResult
						Count2 += 1
						
						return
					end
					return
				elseif Flag2 or Flag3 then
					if not Flag1 then
						if not Flag and (not ActiveTurnHandle.state(false).isDone and (p1.getCasSessionId() == CasSessionId and (ActiveTurnHandle.isCurrentOwner == nil or ActiveTurnHandle.isCurrentOwner()))) then
							Flag1 = true
							Smallest = ResolvePositiveNumberResult
							Callback(0)
							
							return
						end
						return
					end
				elseif not Flag1 then
					return
				end
				Flag1 = false
				Smallest = ResolvePositiveNumberResult
				Count2 += 1
			end
			
			local function refreshSequenceGapState()
				-- upvalues: ActiveTurnHandle (copy), v1 (ref), Flag3 (ref), Count1 (ref), ResolveNonNegativeNumberResult1 (copy), Flag (ref), p1 (upval), CasSessionId (copy), Flag1 (ref), Smallest (ref), ResolvePositiveNumberResult (copy), Count2 (ref), Flag2 (ref), Callback (ref), shouldStopPolling (copy)
				local HasSequenceGapFunction = ActiveTurnHandle.hasSequenceGap
				local HasSequenceGap = HasSequenceGapFunction ~= nil and HasSequenceGapFunction()
				
				if HasSequenceGap == v1 then return end
				v1 = HasSequenceGap
				Flag3 = false
				Count1 += 1
				local Count: number = Count1
				
				if HasSequenceGap then
					task.delay(ResolveNonNegativeNumberResult1, function()
						-- upvalues: Count (copy), Count1 (upval), Flag (upval), ActiveTurnHandle (upval), p1 (upval), CasSessionId (upval), v1 (upval), Flag3 (upval), Flag1 (upval), Smallest (upval), ResolvePositiveNumberResult (upval), Count2 (upval), Flag2 (upval), Callback (upval), shouldStopPolling (upval)
						if Count ~= Count1 or (shouldStopPolling() or not v1) then return end
						Flag3 = true
						
						if shouldStopPolling() then
							if Flag1 then
								Flag1 = false
								Smallest = ResolvePositiveNumberResult
								Count2 += 1
								
								return
							end
							return
						elseif Flag2 or Flag3 then
							if not Flag1 then
								if not Flag and (not ActiveTurnHandle.state(false).isDone and (p1.getCasSessionId() == CasSessionId and (ActiveTurnHandle.isCurrentOwner == nil or ActiveTurnHandle.isCurrentOwner()))) then
									Flag1 = true
									Smallest = ResolvePositiveNumberResult
									Callback(0)
									
									return
								end
								return
							end
						elseif not Flag1 then
							return
						end
						Flag1 = false
						Smallest = ResolvePositiveNumberResult
						Count2 += 1
					end)
				end
				if shouldStopPolling() then
					if Flag1 then
						Flag1 = false
						Smallest = ResolvePositiveNumberResult
						Count2 += 1
						
						return
					end
					return
				elseif Flag2 or Flag3 then
					if not Flag1 then
						if not Flag and (not ActiveTurnHandle.state(false).isDone and (p1.getCasSessionId() == CasSessionId and (ActiveTurnHandle.isCurrentOwner == nil or ActiveTurnHandle.isCurrentOwner()))) then
							Flag1 = true
							Smallest = ResolvePositiveNumberResult
							Callback(0)
							
							return
						end
						return
					end
				elseif not Flag1 then
					return
				end
				Flag1 = false
				Smallest = ResolvePositiveNumberResult
				Count2 += 1
			end
			
			local _ = nil
			
			local function v36(Delay)
				-- upvalues: Flag4 (ref), Count (ref), Flag (ref), ActiveTurnHandle (copy), p1 (upval), CasSessionId (copy), ResolveNonNegativeNumberResult (copy), ClockTime (ref), v36 (ref), Flag2 (ref), Flag1 (ref), Smallest (ref), ResolvePositiveNumberResult (copy), Count2 (ref), Flag3 (ref), Callback (ref), shouldStopPolling (copy)
				if not Flag4 then
					Flag4 = true
					local Count1 = Count
					task.delay(Delay, function()
						-- upvalues: Flag4 (upval), Count1 (copy), Count (upval), Flag (upval), ActiveTurnHandle (upval), p1 (upval), CasSessionId (upval), ResolveNonNegativeNumberResult (upval), ClockTime (upval), v36 (upval), Flag2 (upval), Flag1 (upval), Smallest (upval), ResolvePositiveNumberResult (upval), Count2 (upval), Flag3 (upval), Callback (upval), shouldStopPolling (upval)
						Flag4 = false
						
						if Count1 ~= Count or shouldStopPolling() then return end
						local ResolveNonNegativeNumberResultDelta = ResolveNonNegativeNumberResult - (os.clock() - ClockTime)
						
						if ResolveNonNegativeNumberResultDelta > 0 then
							v36(ResolveNonNegativeNumberResultDelta)
							
							return
						end
						Flag2 = true
						
						if shouldStopPolling() then
							if Flag1 then
								Flag1 = false
								Smallest = ResolvePositiveNumberResult
								Count2 += 1
								
								return
							end
							return
						elseif Flag2 or Flag3 then
							if not Flag1 then
								if not Flag and (not ActiveTurnHandle.state(false).isDone and (p1.getCasSessionId() == CasSessionId and (ActiveTurnHandle.isCurrentOwner == nil or ActiveTurnHandle.isCurrentOwner()))) then
									Flag1 = true
									Smallest = ResolvePositiveNumberResult
									Callback(0)
									
									return
								end
								return
							end
						elseif not Flag1 then
							return
						end
						Flag1 = false
						Smallest = ResolvePositiveNumberResult
						Count2 += 1
					end)
				end
			end
			
			local function noteRtnActivity() --[[ Line: 219 | Recovered 2 calls inlined by the compiler ]]
				-- upvalues: ClockTime (ref), Flag2 (ref), Flag (ref), ActiveTurnHandle (copy), p1 (upval), CasSessionId (copy), Flag1 (ref), Smallest (ref), ResolvePositiveNumberResult (copy), Count2 (ref), Flag3 (ref), Callback (ref), v36 (ref), ResolveNonNegativeNumberResult (copy), stopPolling (copy), startPolling (copy), shouldStopPolling (copy)
				ClockTime = os.clock()
				Flag2 = false
				
				if shouldStopPolling() then
					stopPolling()
				elseif Flag2 or Flag3 then
					startPolling()
				else
					stopPolling()
				end
				v36(ResolveNonNegativeNumberResult)
			end
			
			Callback = function(Delay)
				-- upvalues: Count2 (ref), Flag1 (ref), Flag (ref), ActiveTurnHandle (copy), p1 (upval), CasSessionId (copy), FFlagBuildExperienceHistoryPollTelemetry (upval), Flag2 (ref), Flag3 (ref), pollSessionHistory (upval), AfterSequenceId (copy), p3 (copy), shouldStopPolling (copy), Smallest (ref), ResolvePositiveNumberResult (copy), refreshSequenceGapState (copy), Callback (ref), ResolvePositiveNumberResult1 (ref), ConstantsModule (upval), stopPolling (copy), startPolling (copy)
				Count2 += 1
				local Count: number = Count2
				task.delay(Delay, function()
					-- upvalues: Count (copy), Count2 (upval), Flag1 (upval), Flag (upval), ActiveTurnHandle (upval), p1 (upval), CasSessionId (upval), FFlagBuildExperienceHistoryPollTelemetry (upval), Flag2 (upval), Flag3 (upval), pollSessionHistory (upval), AfterSequenceId (upval), p3 (upval), shouldStopPolling (upval), Smallest (upval), ResolvePositiveNumberResult (upval), refreshSequenceGapState (upval), Callback (upval), ResolvePositiveNumberResult1 (upval), ConstantsModule (upval), stopPolling (upval), startPolling (upval)
					if Count ~= Count2 or not Flag1 or shouldStopPolling() then return end
					local Both: string? = nil
					local PriorSequenceId = nil
					
					if FFlagBuildExperienceHistoryPollTelemetry then
						Both = if Flag2 and Flag3 then "both" elseif Flag3 then "sequence_gap" else "rtn_idle"
						local GetLatestProcessedSequenceNumberFunction = ActiveTurnHandle.getLatestProcessedSequenceNumber
						PriorSequenceId = if GetLatestProcessedSequenceNumberFunction == nil then nil else GetLatestProcessedSequenceNumberFunction()
					end
					local PollSessionHistoryResult = pollSessionHistory(CasSessionId, AfterSequenceId, p3.onDroppedChatMessage, shouldStopPolling, Both, PriorSequenceId)
					
					if not Flag and (not ActiveTurnHandle.state(false).isDone and (p1.getCasSessionId() == CasSessionId and (ActiveTurnHandle.isCurrentOwner == nil or ActiveTurnHandle.isCurrentOwner()))) then
						refreshSequenceGapState()
						
						if shouldStopPolling() then
							stopPolling()
						elseif Flag2 or Flag3 then
							startPolling()
						else
							stopPolling()
						end
						if not Flag1 then return end
						if PollSessionHistoryResult then
							Smallest = ResolvePositiveNumberResult
						else
							Smallest = math.min(ResolvePositiveNumberResult1, Smallest * ConstantsModule.getPollBackoffMultiplier())
						end
						Callback(Smallest)
					elseif Flag1 then
						Flag1 = false
						Smallest = ResolvePositiveNumberResult
						Count2 += 1
					end
				end)
			end
			
			local OnNotificationResult = ActiveTurnHandle.onNotification(function()
				-- upvalues: ClockTime (ref), Flag2 (ref), Flag (ref), ActiveTurnHandle (copy), p1 (upval), CasSessionId (copy), Flag1 (ref), Smallest (ref), ResolvePositiveNumberResult (copy), Count2 (ref), Flag3 (ref), Callback (ref), v36 (ref), ResolveNonNegativeNumberResult (copy), refreshSequenceGapState (copy), stopPolling (copy), startPolling (copy), shouldStopPolling (copy), noteRtnActivity (copy)
				noteRtnActivity()
				refreshSequenceGapState()
			end)
			refreshSequenceGapState()
			noteRtnActivity()
			return function()
				-- upvalues: Flag (ref), Count (ref), Count1 (ref), Count2 (ref), OnNotificationResult (copy)
				Flag = true
				Count += 1
				Count1 += 1
				Count2 += 1
				OnNotificationResult()
			end
		end
		
		return {
			startPollingTurnFromHistory = startPollingTurnFromHistory,
			startPollingActiveTurn = function(CasSessionId, p2)
				-- upvalues: p1 (copy), startPollingTurnFromHistory (copy)
				local ActiveTurnHandle = p1.deps.getActiveTurnHandle(CasSessionId)
				
				return if ActiveTurnHandle == nil then function() end else startPollingTurnFromHistory(CasSessionId, ActiveTurnHandle, p2)
			end
		}
	end
}