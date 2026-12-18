local AcpProtocolModule = require(script.Parent.Parent.Acp.AcpProtocol)
local FFlagCreatorAgentChatUseSessionSync = require(script:FindFirstAncestor("BuildUI").CASDataHydration.Flags).FFlagCreatorAgentChatUseSessionSync
local _ = require(script.Parent.Parent.types)
local SessionHistoryMergeModule = require(script.Parent.Parent.sessionHistoryMerge)
local ConstantsModule = require(script.Parent.constants)
local HistoryPageUtilsModule = require(script.Parent.historyPageUtils)
local _ = require(script.Parent.sessionDeps)

return {
	createHistoryLoader = function(p1, Callback)
		-- upvalues: HistoryPageUtilsModule (copy), SessionHistoryMergeModule (copy), ConstantsModule (copy), FFlagCreatorAgentChatUseSessionSync (copy), AcpProtocolModule (copy)
		local Count = 0
		local CasSessionId = nil
		local v1 = nil
		local v2 = nil
		local v3 = nil
		
		local function _(RefreshGeneration): boolean
			-- upvalues: p1 (copy)
			return RefreshGeneration ~= p1.getRefreshGeneration()
		end
		
		local _ = function(p2)
			-- upvalues: CasSessionId (ref), p1 (copy)
			if CasSessionId == p2 then
				p1.setHistoryLoadInFlight(false)
				CasSessionId = nil
			end
		end
		
		local _ = function(p2): boolean
			-- upvalues: p1 (copy), CasSessionId (ref)
			if p1.getHistoryLoadInFlight() then
				if CasSessionId == p2 then
					return false
				end
				p1.setHistoryLoadInFlight(false)
				CasSessionId = nil
			end
			CasSessionId = p2
			p1.setHistoryLoadInFlight(true)
			
			return true
		end
		
		local function loadHistoryPage(CasSessionId, HistoryPageToken, Callback1)
			-- upvalues: Callback (copy), p1 (copy), HistoryPageUtilsModule (upval)
			local AwaitRequestStateCancelledResult = if Callback == nil then HistoryPageUtilsModule.awaitRequestStateCancelled(p1.deps.sessionLoad(CasSessionId, { historyPageToken = HistoryPageToken }).state, Callback1) else Callback(CasSessionId, HistoryPageToken, Callback1, 1e999)
			
			if Callback1() or AwaitRequestStateCancelledResult.status ~= "succeeded" then
				return false, {}, nil
			end
			if HistoryPageToken == nil and Callback == nil then
				p1.onInitialSessionLoad(CasSessionId, AwaitRequestStateCancelledResult.result)
			end
			return true, HistoryPageUtilsModule.getSessionLoadHistory(AwaitRequestStateCancelledResult.result), HistoryPageUtilsModule.getNextHistoryPageToken(AwaitRequestStateCancelledResult.result)
		end
		
		local _ = function(CasSessionId, RefreshGeneration, Callback)
			-- upvalues: p1 (copy)
			return Callback() or (p1.getCasSessionId() ~= CasSessionId or RefreshGeneration ~= p1.getRefreshGeneration())
		end
		
		local _ = function(CasSessionId, Count1, RefreshGeneration, Callback)
			-- upvalues: p1 (copy), Count (ref)
			return (if Callback() then Callback() else p1.getCasSessionId() ~= CasSessionId or RefreshGeneration ~= p1.getRefreshGeneration()) or Count1 ~= Count
		end
		
		local function commitRefreshedHistory(CasSessionId, RefreshGeneration, p2, NextHistoryPageToken, Callback): boolean
			-- upvalues: p1 (copy), SessionHistoryMergeModule (upval)
			if Callback() or (p1.getCasSessionId() ~= CasSessionId or RefreshGeneration ~= p1.getRefreshGeneration()) then
				return false
			end
			local t = {}
			local t1 = {}
			SessionHistoryMergeModule.mergeHistoryIntoMap(t, p2, t1)
			
			for i, value in p1.getOverlayBySequenceId() do
				if t[i] == nil then
					t1[i] = value
				end
			end
			p1.setLoadedBySequenceId(t)
			p1.setOverlayBySequenceId(t1)
			p1.setNextHistoryPageToken(NextHistoryPageToken)
			p1.noteHistorySequenceIds(p2)
			p1.notifyMergedHistoryChanged()
			p1.markHistoryLoaded()
			
			return true
		end
		
		local _ = function(p3, p4, p5, p6, p7)
			-- upvalues: ConstantsModule (upval), p1 (copy), Count (ref), loadHistoryPage (copy)
			task.spawn(function()
				-- upvalues: p4 (copy), ConstantsModule (upval), p3 (copy), p6 (copy), p7 (copy), p5 (copy), p1 (upval), Count (upval), loadHistoryPage (upval)
				local HistoryPageToken = p4
				local PrefetchHistoryPagesOnRefresh = ConstantsModule.getPrefetchHistoryPagesOnRefresh()
				while PrefetchHistoryPagesOnRefresh > 0 and HistoryPageToken ~= nil do
					if p5() or (p1.getCasSessionId() ~= p3 or p7 ~= p1.getRefreshGeneration()) or p6 ~= Count then break end
					local v4, v5, v6 = loadHistoryPage(p3, HistoryPageToken, p5)
					
					if not v4 or (p5() or (p1.getCasSessionId() ~= p3 or p7 ~= p1.getRefreshGeneration()) or p6 ~= Count) then break end
					p1.mergeHistoryPage(v5, v6)
					HistoryPageToken = v6
					PrefetchHistoryPagesOnRefresh -= 1
				end
			end)
		end
		
		local _ = function(): number
			-- upvalues: Count (ref)
			Count += 1
			
			return Count
		end
		
		local function trySyncWarmRefresh(CasSessionId, RefreshGeneration, Callback): string
			-- upvalues: p1 (copy), FFlagCreatorAgentChatUseSessionSync (upval), HistoryPageUtilsModule (upval), v2 (ref), v3 (ref), ConstantsModule (upval), AcpProtocolModule (upval), SessionHistoryMergeModule (upval)
			local SessionSyncFunction = p1.deps.sessionSync
			
			if not FFlagCreatorAgentChatUseSessionSync or SessionSyncFunction == nil or p1.getHasLoadedHistory == nil or not p1.getHasLoadedHistory() or p1.hasObservedModels ~= nil and not p1.hasObservedModels() then
				return "fallback"
			end
			local MaxHistorySequenceIdFromMap = HistoryPageUtilsModule.getMaxHistorySequenceIdFromMap(p1.getLoadedBySequenceId())
			
			if MaxHistorySequenceIdFromMap == nil then
				return "fallback"
			end
			local AfterSequenceId = MaxHistorySequenceIdFromMap
			
			if v2 == CasSessionId and v3 ~= nil and AfterSequenceId < v3 then
				AfterSequenceId = v3
			end
			local t = {}
			local t2 = {}
			local PageToken = nil
			local Count = 0
			local Largest = math.max(1, ConstantsModule.getMaxReconciliationHistoryPages())
			local AfterSequenceId1 = AfterSequenceId
			local SessionSyncResult = nil
			local AwaitRequestStateCancelledResult = nil
			while true do
				Count += 1
				SessionSyncResult = SessionSyncFunction(CasSessionId, { afterSequenceId = AfterSequenceId, pageToken = PageToken })
				AwaitRequestStateCancelledResult = HistoryPageUtilsModule.awaitRequestStateCancelled(SessionSyncResult.state, Callback)
				if Callback() or (Callback() or (p1.getCasSessionId() ~= CasSessionId or RefreshGeneration ~= p1.getRefreshGeneration())) then break end
				if AwaitRequestStateCancelledResult.status ~= "succeeded" then
					return if AwaitRequestStateCancelledResult.errorCode == AcpProtocolModule.ErrorCodes.MethodNotFound then "fallback" else "aborted"
				end
				local SessionSyncEvents = HistoryPageUtilsModule.getSessionSyncEvents(AwaitRequestStateCancelledResult.result)
				HistoryPageUtilsModule.appendUniqueHistoryBySequenceId(t, SessionSyncEvents, t2)
				local SessionSyncMaxSequenceId = HistoryPageUtilsModule.getSessionSyncMaxSequenceId(AwaitRequestStateCancelledResult.result) or HistoryPageUtilsModule.getMaxHistorySequenceId(SessionSyncEvents)
				
				if SessionSyncMaxSequenceId ~= nil and AfterSequenceId1 < SessionSyncMaxSequenceId then
					AfterSequenceId1 = SessionSyncMaxSequenceId
				end
				local SessionSyncNextPageToken = HistoryPageUtilsModule.getSessionSyncNextPageToken(AwaitRequestStateCancelledResult.result)
				
				if AwaitRequestStateCancelledResult.result ~= nil and AwaitRequestStateCancelledResult.result.hasMore == true and SessionSyncNextPageToken ~= nil then
					if Largest <= Count then
						return "fallback"
					end
					PageToken = SessionSyncNextPageToken
				end
			end
			if Callback() or (p1.getCasSessionId() ~= CasSessionId or RefreshGeneration ~= p1.getRefreshGeneration()) then
				return "aborted"
			end
			if #t > 0 then
				SessionHistoryMergeModule.mergeHistoryIntoMap(p1.getLoadedBySequenceId(), t, p1.getOverlayBySequenceId())
				p1.noteHistorySequenceIds(t)
			end
			v2 = CasSessionId
			v3 = AfterSequenceId1
			
			if p1.noteObservedSequenceId ~= nil then
				p1.noteObservedSequenceId(AfterSequenceId1)
			end
			p1.notifyMergedHistoryChanged()
			p1.markHistoryLoaded()
			
			return "succeeded"
		end
		
		local Callback1 = nil
		
		local function refreshSession(Callback, p8): boolean
			-- upvalues: p1 (copy), CasSessionId (ref), FFlagCreatorAgentChatUseSessionSync (upval), trySyncWarmRefresh (copy), HistoryPageUtilsModule (upval), loadHistoryPage (copy), ConstantsModule (upval), commitRefreshedHistory (copy), Callback1 (ref), Count (ref)
			local CasSessionId1 = p1.getCasSessionId()
			
			if CasSessionId1 == nil or CasSessionId1 == "" then
				return false
			end
			local RefreshGeneration = p1.getRefreshGeneration()
			local Flag = nil
			repeat
				if p1.getHistoryLoadInFlight() then
					if CasSessionId == CasSessionId1 then
						Flag = false
						break
					end
					p1.setHistoryLoadInFlight(false)
					CasSessionId = nil
				end
				CasSessionId = CasSessionId1
				p1.setHistoryLoadInFlight(true)
				Flag = true
			until true
			if not Flag then
				return false
			end
			if FFlagCreatorAgentChatUseSessionSync then
				local TrySyncWarmRefreshResult = trySyncWarmRefresh(CasSessionId1, RefreshGeneration, Callback)
				
				if TrySyncWarmRefreshResult == "succeeded" then
					if CasSessionId == CasSessionId1 then
						p1.setHistoryLoadInFlight(false)
						CasSessionId = nil
					end
					return true
				elseif TrySyncWarmRefreshResult == "aborted" then
					if CasSessionId == CasSessionId1 then
						p1.setHistoryLoadInFlight(false)
						CasSessionId = nil
					end
					return false
				end
			end
			local MergedHistory = p1.buildMergedHistory()
			local CollectSequenceIdsResult = HistoryPageUtilsModule.collectSequenceIds(MergedHistory)
			local v4 = #MergedHistory > 0
			local NoV51 = not v4
			local t = {}
			local t3 = {}
			local NextHistoryPageToken = nil
			local Count1 = 0
			repeat
				Count1 += 1
				local HistoryPage, HistoryPage2, HistoryPage3 = loadHistoryPage(CasSessionId1, NextHistoryPageToken, Callback)
				if HistoryPage and (not Callback() and (p1.getCasSessionId() == CasSessionId1 and RefreshGeneration == p1.getRefreshGeneration())) then
					if v4 and HistoryPageUtilsModule.historyOverlapsSequenceIds(HistoryPage2, CollectSequenceIdsResult) then
						NoV51 = true
					end
					HistoryPageUtilsModule.appendUniqueHistoryBySequenceId(t, HistoryPage2, t3)
					NextHistoryPageToken = HistoryPage3
				else
					if CasSessionId == CasSessionId1 then
						p1.setHistoryLoadInFlight(false)
						CasSessionId = nil
					end
					return false
				end
			until not v4 or NoV51 or NextHistoryPageToken == nil or ConstantsModule.getMaxReconciliationHistoryPages() <= Count1
			if v4 and NoV51 then
				if HistoryPageUtilsModule.appendUniqueHistoryBySequenceId(t, MergedHistory, t3) > 0 then
					NextHistoryPageToken = p1.getNextHistoryPageToken()
				end
			elseif v4 then
				HistoryPageUtilsModule.appendUniqueHistoryBySequenceId(t, MergedHistory, t3)
			end
			if commitRefreshedHistory(CasSessionId1, RefreshGeneration, t, NextHistoryPageToken, Callback) then
				if CasSessionId == CasSessionId1 then
					p1.setHistoryLoadInFlight(false)
					CasSessionId = nil
				end
				if not v4 and NextHistoryPageToken ~= nil then
					if p8 then
						Callback1(ConstantsModule.getPrefetchHistoryPagesOnRefresh(), Callback, nil)
					else
						Count += 1
						local Count2: number = Count
						task.defer(function()
							-- upvalues: CasSessionId1 (copy), NextHistoryPageToken (ref), Callback (copy), Count2 (copy), RefreshGeneration (copy), ConstantsModule (upval), p1 (upval), Count (upval), loadHistoryPage (upval)
							local NextHistoryPageToken1 = NextHistoryPageToken
							task.spawn(function()
								-- upvalues: NextHistoryPageToken1 (copy), ConstantsModule (upval), CasSessionId1 (copy), Count2 (copy), RefreshGeneration (copy), Callback (copy), p1 (upval), Count (upval), loadHistoryPage (upval)
								local HistoryPageToken = NextHistoryPageToken1
								local PrefetchHistoryPagesOnRefresh = ConstantsModule.getPrefetchHistoryPagesOnRefresh()
								while PrefetchHistoryPagesOnRefresh > 0 and HistoryPageToken ~= nil do
									if Callback() or (p1.getCasSessionId() ~= CasSessionId1 or RefreshGeneration ~= p1.getRefreshGeneration()) or Count2 ~= Count then break end
									local v5, v6, v7 = loadHistoryPage(CasSessionId1, HistoryPageToken, Callback)
									
									if not v5 or (Callback() or (p1.getCasSessionId() ~= CasSessionId1 or RefreshGeneration ~= p1.getRefreshGeneration()) or Count2 ~= Count) then break end
									p1.mergeHistoryPage(v6, v7)
									HistoryPageToken = v7
									PrefetchHistoryPagesOnRefresh -= 1
								end
							end)
						end)
					end
				end
				return true
			else
				if CasSessionId == CasSessionId1 then
					p1.setHistoryLoadInFlight(false)
					CasSessionId = nil
				end
				return false
			end
		end
		
		local function loadOlderHistoryPage(Callback)
			-- upvalues: p1 (copy), CasSessionId (ref), loadHistoryPage (copy)
			local CasSessionId1 = p1.getCasSessionId()
			local NextHistoryPageToken = p1.getNextHistoryPageToken()
			
			if CasSessionId1 == nil or NextHistoryPageToken == nil then
				return false, nil, nil, nil
			end
			local RefreshGeneration = p1.getRefreshGeneration()
			local Flag = nil
			repeat
				if p1.getHistoryLoadInFlight() then
					if CasSessionId == CasSessionId1 then
						Flag = false
						break
					end
					p1.setHistoryLoadInFlight(false)
					CasSessionId = nil
				end
				CasSessionId = CasSessionId1
				p1.setHistoryLoadInFlight(true)
				Flag = true
			until true
			if not Flag then
				return false, nil, nil, nil
			end
			local HistoryPage, HistoryPage2, HistoryPage3 = loadHistoryPage(CasSessionId1, NextHistoryPageToken, Callback)
			
			if HistoryPage and (not Callback() and (p1.getCasSessionId() == CasSessionId1 and RefreshGeneration == p1.getRefreshGeneration())) then
				p1.mergeHistoryPage(HistoryPage2, HistoryPage3)
				
				if CasSessionId == CasSessionId1 then
					p1.setHistoryLoadInFlight(false)
					CasSessionId = nil
				end
				if Callback() or (p1.getCasSessionId() ~= CasSessionId1 or RefreshGeneration ~= p1.getRefreshGeneration()) then
					return false, nil, nil, nil
				else
					return true, CasSessionId1, RefreshGeneration, HistoryPage3
				end
			else
				if CasSessionId == CasSessionId1 then
					p1.setHistoryLoadInFlight(false)
					CasSessionId = nil
				end
				return false, nil, nil, nil
			end
		end
		
		Callback1 = function(MinimumPagesRemaining: number, IsCancelled, ShouldContinue)
			-- upvalues: p1 (copy), v1 (ref), loadOlderHistoryPage (copy)
			local CasSessionId = p1.getCasSessionId()
			
			if CasSessionId == nil or p1.getNextHistoryPageToken() == nil then return end
			local RefreshGeneration = p1.getRefreshGeneration()
			local v5 = v1
			
			if v5 == nil or v5.sessionId ~= CasSessionId or v5.refreshGeneration ~= RefreshGeneration then
				local config = {
					sessionId = CasSessionId,
					refreshGeneration = RefreshGeneration,
					minimumPagesRemaining = MinimumPagesRemaining,
					isCancelled = IsCancelled,
					shouldContinue = ShouldContinue
				}
				v1 = config
				task.defer(function()
					-- upvalues: config (copy), p1 (upval), loadOlderHistoryPage (upval), v1 (upval)
					local Success, Result = xpcall(function()
						-- upvalues: config (upval), p1 (upval), loadOlderHistoryPage (upval), v1 (upval)
						while true do
							local SessionId = config.sessionId
							local RefreshGeneration = config.refreshGeneration
							if config.isCancelled() or (p1.getCasSessionId() ~= SessionId or RefreshGeneration ~= p1.getRefreshGeneration()) or p1.getNextHistoryPageToken() == nil or (config.minimumPagesRemaining <= 0 and (config.shouldContinue == nil or not config.shouldContinue()) or not loadOlderHistoryPage(function()
								-- upvalues: config (upval), v1 (upval)
								return config.isCancelled() or v1 ~= config
							end)) then break end
							if config.minimumPagesRemaining > 0 then
								config.minimumPagesRemaining -= 1
							end
							task.wait()
						end
					end, debug.traceback)
					
					if v1 == config then
						v1 = nil
					end
					if not Success then
						error(Result)
					end
				end)
				
				return
			end
			v5.minimumPagesRemaining = math.max(v5.minimumPagesRemaining, MinimumPagesRemaining)
			v5.isCancelled = IsCancelled
			
			if ShouldContinue ~= nil then
				v5.shouldContinue = ShouldContinue
			end
		end
		
		return {
			refreshSession = refreshSession,
			loadOlderHistory = function(Callback)
				-- upvalues: loadOlderHistoryPage (copy), Count (ref), ConstantsModule (upval), p1 (copy), loadHistoryPage (copy)
				local OlderHistoryPage, OlderHistoryPage2, OlderHistoryPage3, OlderHistoryPage4 = loadOlderHistoryPage(Callback)
				
				if OlderHistoryPage and OlderHistoryPage2 ~= nil and OlderHistoryPage3 ~= nil and OlderHistoryPage4 ~= nil then
					Count += 1
					local Count1: number = Count
					task.defer(function()
						-- upvalues: OlderHistoryPage2 (copy), OlderHistoryPage4 (copy), Callback (copy), Count1 (copy), OlderHistoryPage3 (copy), ConstantsModule (upval), p1 (upval), Count (upval), loadHistoryPage (upval)
						task.spawn(function()
							-- upvalues: OlderHistoryPage4 (copy), ConstantsModule (upval), OlderHistoryPage2 (copy), Count1 (copy), OlderHistoryPage3 (copy), Callback (copy), p1 (upval), Count (upval), loadHistoryPage (upval)
							local HistoryPageToken = OlderHistoryPage4
							local PrefetchHistoryPagesOnRefresh = ConstantsModule.getPrefetchHistoryPagesOnRefresh()
							while PrefetchHistoryPagesOnRefresh > 0 and HistoryPageToken ~= nil do
								if Callback() or (p1.getCasSessionId() ~= OlderHistoryPage2 or OlderHistoryPage3 ~= p1.getRefreshGeneration()) or Count1 ~= Count then break end
								local v6, v7, v8 = loadHistoryPage(OlderHistoryPage2, HistoryPageToken, Callback)
								
								if not v6 or (Callback() or (p1.getCasSessionId() ~= OlderHistoryPage2 or OlderHistoryPage3 ~= p1.getRefreshGeneration()) or Count1 ~= Count) then break end
								p1.mergeHistoryPage(v7, v8)
								HistoryPageToken = v8
								PrefetchHistoryPagesOnRefresh -= 1
							end
						end)
					end)
				end
				return OlderHistoryPage
			end,
			requestOlderHistoryWhile = function(IsCancelled, ShouldContinue)
				-- upvalues: Callback1 (ref)
				Callback1(0, IsCancelled, ShouldContinue)
			end
		}
	end
}