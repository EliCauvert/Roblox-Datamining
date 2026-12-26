-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 11.3ms ]]

local _ = require(script.Parent.Parent.types)
local SessionHistoryMergeModule = require(script.Parent.Parent.sessionHistoryMerge)
local ConstantsModule = require(script.Parent.constants)
local HistoryPageUtilsModule = require(script.Parent.historyPageUtils)
local _ = require(script.Parent.sessionDeps)

return {
	createHistoryLoader = function(p1, Callback)
		-- upvalues: HistoryPageUtilsModule (copy), SessionHistoryMergeModule (copy), ConstantsModule (copy)
		local Count = 0
		local CasSessionId = nil
		local v1 = nil
		
		local function isRefreshGenerationStale(RefreshGeneration): boolean --[[ Line: 52 | Recovered 6 calls inlined by the compiler ]]
			-- upvalues: p1 (copy)
			return RefreshGeneration ~= p1.getRefreshGeneration()
		end
		
		local function clearHistoryLoadInFlightIfOwned(CasSessionId1) --[[ Line: 56 | Recovered 5 calls inlined by the compiler ]]
			-- upvalues: CasSessionId (ref), p1 (copy)
			if CasSessionId == CasSessionId1 then
				p1.setHistoryLoadInFlight(false)
				CasSessionId = nil
			end
		end
		
		local function tryAcquireHistoryLoad(p2): boolean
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
			local AwaitRequestStateCancelledResult = if Callback == nil then HistoryPageUtilsModule.awaitRequestStateCancelled(p1.deps.sessionLoad(CasSessionId, { historyPageToken = HistoryPageToken }).state, Callback1) else Callback(CasSessionId, HistoryPageToken, Callback1, math.huge)
			
			if Callback1() or AwaitRequestStateCancelledResult.status ~= "succeeded" then
				return false, {}, nil
			end
			if HistoryPageToken == nil and Callback == nil then
				p1.onInitialSessionLoad(CasSessionId, AwaitRequestStateCancelledResult.result)
			end
			return true, HistoryPageUtilsModule.getSessionLoadHistory(AwaitRequestStateCancelledResult.result), HistoryPageUtilsModule.getNextHistoryPageToken(AwaitRequestStateCancelledResult.result)
		end
		
		local function isSessionLoadStale(CasSessionId, RefreshGeneration, Callback) --[[ Line: 100 | Recovered 4 calls inlined by the compiler ]]
			-- upvalues: p1 (copy), isRefreshGenerationStale (copy)
			return Callback() or (p1.getCasSessionId() ~= CasSessionId or isRefreshGenerationStale(RefreshGeneration))
		end
		
		local function isPrefetchStale(CasSessionId, Count1, p2, Callback)
			-- upvalues: p1 (copy), Count (ref), isRefreshGenerationStale (copy)
			return (if Callback() then Callback() else p1.getCasSessionId() ~= CasSessionId or isRefreshGenerationStale(p2)) or Count1 ~= Count
		end
		
		local function commitRefreshedHistory(CasSessionId, RefreshGeneration, p2, NextHistoryPageToken, p3): boolean
			-- upvalues: p1 (copy), SessionHistoryMergeModule (upval), isRefreshGenerationStale (copy), isSessionLoadStale (copy)
			if isSessionLoadStale(CasSessionId, RefreshGeneration, p3) then
				return false
			end
			local T = {}
			local T1 = {}
			SessionHistoryMergeModule.mergeHistoryIntoMap(T, p2, T1)
			
			for i, Value in p1.getOverlayBySequenceId() do
				if T[i] == nil then
					T1[i] = Value
				end
			end
			p1.setLoadedBySequenceId(T)
			p1.setOverlayBySequenceId(T1)
			p1.setNextHistoryPageToken(NextHistoryPageToken)
			p1.noteHistorySequenceIds(p2)
			p1.notifyMergedHistoryChanged()
			p1.markHistoryLoaded()
			
			return true
		end
		
		local function prefetchOlderHistoryPagesInBackground(p4, p5, p6, p7, p8)
			-- upvalues: ConstantsModule (upval), p1 (copy), Count (ref), loadHistoryPage (copy), isRefreshGenerationStale (copy), isSessionLoadStale (copy)
			task.spawn(function()
				-- upvalues: p5 (copy), ConstantsModule (upval), p4 (copy), p7 (copy), p8 (copy), p6 (copy), p1 (upval), Count (upval), loadHistoryPage (upval), isRefreshGenerationStale (upval), isSessionLoadStale (upval)
				local HistoryPageToken = p5
				local PrefetchHistoryPagesOnRefresh = ConstantsModule.getPrefetchHistoryPagesOnRefresh()
				while PrefetchHistoryPagesOnRefresh > 0 and HistoryPageToken ~= nil do
					if isSessionLoadStale(p4, p8, p6) or p7 ~= Count then break end
					local v2, v3, v4 = loadHistoryPage(p4, HistoryPageToken, p6)
					
					if not v2 or (isSessionLoadStale(p4, p8, p6) or p7 ~= Count) then break end
					p1.mergeHistoryPage(v3, v4)
					HistoryPageToken = v4
					PrefetchHistoryPagesOnRefresh -= 1
				end
			end)
		end
		
		local function beginPrefetchGeneration(): number
			-- upvalues: Count (ref)
			Count += 1
			
			return Count
		end
		
		local Callback1 = nil
		
		local function refreshSession(Callback, p9): boolean
			-- upvalues: p1 (copy), CasSessionId (ref), HistoryPageUtilsModule (upval), loadHistoryPage (copy), ConstantsModule (upval), commitRefreshedHistory (copy), Callback1 (ref), Count (ref), clearHistoryLoadInFlightIfOwned (copy)
			local CasSessionId1 = p1.getCasSessionId()
			
			if CasSessionId1 == nil or CasSessionId1 == "" then
				return false
			end
			local RefreshGeneration = p1.getRefreshGeneration()
			local Flag = false
			local Flag1 = nil
			
			if p1.getHistoryLoadInFlight() then
				if CasSessionId == CasSessionId1 then
					Flag1 = false
				else
					p1.setHistoryLoadInFlight(false)
					CasSessionId = nil
					Flag = true
				end
			else
				Flag = true
			end
			if Flag then
				CasSessionId = CasSessionId1
				p1.setHistoryLoadInFlight(true)
				Flag1 = true
			end
			if not Flag1 then
				return false
			end
			local MergedHistory = p1.buildMergedHistory()
			local CollectSequenceIdsResult = HistoryPageUtilsModule.collectSequenceIds(MergedHistory)
			local Enabled = #MergedHistory > 0
			local Inverted = not Enabled
			local T = {}
			local T1 = {}
			local NextHistoryPageToken = nil
			local Count1 = 0
			repeat
				Count1 += 1
				local HistoryPage, HistoryPage2, HistoryPage3 = loadHistoryPage(CasSessionId1, NextHistoryPageToken, Callback)
				if HistoryPage and (not Callback() and (p1.getCasSessionId() == CasSessionId1 and RefreshGeneration == p1.getRefreshGeneration())) then
					if Enabled and HistoryPageUtilsModule.historyOverlapsSequenceIds(HistoryPage2, CollectSequenceIdsResult) then
						Inverted = true
					end
					HistoryPageUtilsModule.appendUniqueHistoryBySequenceId(T, HistoryPage2, T1)
					NextHistoryPageToken = HistoryPage3
				else
					clearHistoryLoadInFlightIfOwned(CasSessionId1)
					return false
				end
			until not Enabled or Inverted or NextHistoryPageToken == nil or ConstantsModule.getMaxReconciliationHistoryPages() <= Count1
			if Enabled and Inverted then
				if HistoryPageUtilsModule.appendUniqueHistoryBySequenceId(T, MergedHistory, T1) > 0 then
					NextHistoryPageToken = p1.getNextHistoryPageToken()
				end
			elseif Enabled then
				HistoryPageUtilsModule.appendUniqueHistoryBySequenceId(T, MergedHistory, T1)
			end
			if commitRefreshedHistory(CasSessionId1, RefreshGeneration, T, NextHistoryPageToken, Callback) then
				clearHistoryLoadInFlightIfOwned(CasSessionId1)
				if not Enabled and NextHistoryPageToken ~= nil then
					if p9 then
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
									if isSessionLoadStale(CasSessionId1, RefreshGeneration, Callback) or Count2 ~= Count then break end
									local v2, v3, v4 = loadHistoryPage(CasSessionId1, HistoryPageToken, Callback)
									
									if not v2 or (isSessionLoadStale(CasSessionId1, RefreshGeneration, Callback) or Count2 ~= Count) then break end
									p1.mergeHistoryPage(v3, v4)
									HistoryPageToken = v4
									PrefetchHistoryPagesOnRefresh -= 1
								end
							end)
						end)
					end
				end
				return true
			else
				clearHistoryLoadInFlightIfOwned(CasSessionId1)
				return false
			end
		end
		
		local function loadOlderHistoryPage(Callback)
			-- upvalues: p1 (copy), CasSessionId (ref), loadHistoryPage (copy), clearHistoryLoadInFlightIfOwned (copy), isRefreshGenerationStale (copy), isSessionLoadStale (copy)
			local CasSessionId1 = p1.getCasSessionId()
			local NextHistoryPageToken = p1.getNextHistoryPageToken()
			
			if CasSessionId1 == nil or NextHistoryPageToken == nil then
				return false, nil, nil, nil
			end
			local RefreshGeneration = p1.getRefreshGeneration()
			local Flag = false
			local Flag1 = nil
			
			if p1.getHistoryLoadInFlight() then
				if CasSessionId == CasSessionId1 then
					Flag1 = false
				else
					p1.setHistoryLoadInFlight(false)
					CasSessionId = nil
					Flag = true
				end
			else
				Flag = true
			end
			if Flag then
				CasSessionId = CasSessionId1
				p1.setHistoryLoadInFlight(true)
				Flag1 = true
			end
			if not Flag1 then
				return false, nil, nil, nil
			end
			local HistoryPage, HistoryPage2, HistoryPage3 = loadHistoryPage(CasSessionId1, NextHistoryPageToken, Callback)
			
			if HistoryPage and (not Callback() and (p1.getCasSessionId() == CasSessionId1 and RefreshGeneration == p1.getRefreshGeneration())) then
				p1.mergeHistoryPage(HistoryPage2, HistoryPage3)
				clearHistoryLoadInFlightIfOwned(CasSessionId1)
				if isSessionLoadStale(CasSessionId1, RefreshGeneration, Callback) then
					return false, nil, nil, nil
				else
					return true, CasSessionId1, RefreshGeneration, HistoryPage3
				end
			else
				clearHistoryLoadInFlightIfOwned(CasSessionId1)
				return false, nil, nil, nil
			end
		end
		
		Callback1 = function(MinimumPagesRemaining: number, IsCancelled, ShouldContinue)
			-- upvalues: p1 (copy), v1 (ref), loadOlderHistoryPage (copy)
			local CasSessionId = p1.getCasSessionId()
			
			if CasSessionId == nil or p1.getNextHistoryPageToken() == nil then return end
			local RefreshGeneration = p1.getRefreshGeneration()
			local v2 = v1
			
			if v2 == nil or v2.sessionId ~= CasSessionId or v2.refreshGeneration ~= RefreshGeneration then
				local Data = {
					sessionId = CasSessionId,
					refreshGeneration = RefreshGeneration,
					minimumPagesRemaining = MinimumPagesRemaining,
					isCancelled = IsCancelled,
					shouldContinue = ShouldContinue
				}
				v1 = Data
				task.defer(function()
					-- upvalues: Data (copy), p1 (upval), loadOlderHistoryPage (upval), v1 (upval)
					local Success, Result = xpcall(function()
						-- upvalues: Data (upval), p1 (upval), loadOlderHistoryPage (upval), v1 (upval)
						while true do
							local SessionId = Data.sessionId
							local RefreshGeneration = Data.refreshGeneration
							if not (not Data.isCancelled() and (p1.getCasSessionId() == SessionId and RefreshGeneration == p1.getRefreshGeneration()) and p1.getNextHistoryPageToken() ~= nil and ((Data.minimumPagesRemaining > 0 or Data.shouldContinue ~= nil and Data.shouldContinue()) and loadOlderHistoryPage(function()
								-- upvalues: Data (upval), v1 (upval)
								return Data.isCancelled() or v1 ~= Data
							end))) then break end
							if Data.minimumPagesRemaining > 0 then
								Data.minimumPagesRemaining -= 1
							end
							task.wait()
						end
					end, debug.traceback)
					
					if v1 == Data then
						v1 = nil
					end
					if not Success then
						error(Result)
					end
				end)
				
				return
			end
			v2.minimumPagesRemaining = math.max(v2.minimumPagesRemaining, MinimumPagesRemaining)
			v2.isCancelled = IsCancelled
			
			if ShouldContinue ~= nil then
				v2.shouldContinue = ShouldContinue
			end
		end
		
		return {
			refreshSession = refreshSession,
			loadOlderHistory = function(p10)
				-- upvalues: loadOlderHistoryPage (copy), Count (ref), ConstantsModule (upval), p1 (copy), loadHistoryPage (copy)
				local OlderHistoryPage, OlderHistoryPage2, OlderHistoryPage3, OlderHistoryPage4 = loadOlderHistoryPage(p10)
				
				if OlderHistoryPage and OlderHistoryPage2 ~= nil and OlderHistoryPage3 ~= nil and OlderHistoryPage4 ~= nil then
					Count += 1
					local Count1: number = Count
					task.defer(function()
						-- upvalues: OlderHistoryPage2 (copy), OlderHistoryPage4 (copy), p10 (copy), Count1 (copy), OlderHistoryPage3 (copy), ConstantsModule (upval), p1 (upval), Count (upval), loadHistoryPage (upval)
						task.spawn(function()
							-- upvalues: OlderHistoryPage4 (copy), ConstantsModule (upval), OlderHistoryPage2 (copy), Count1 (copy), OlderHistoryPage3 (copy), p10 (copy), p1 (upval), Count (upval), loadHistoryPage (upval)
							local HistoryPageToken = OlderHistoryPage4
							local PrefetchHistoryPagesOnRefresh = ConstantsModule.getPrefetchHistoryPagesOnRefresh()
							while PrefetchHistoryPagesOnRefresh > 0 and HistoryPageToken ~= nil do
								if isSessionLoadStale(OlderHistoryPage2, OlderHistoryPage3, p10) or Count1 ~= Count then break end
								local v3, v4, v5 = loadHistoryPage(OlderHistoryPage2, HistoryPageToken, p10)
								
								if not v3 or (isSessionLoadStale(OlderHistoryPage2, OlderHistoryPage3, p10) or Count1 ~= Count) then break end
								p1.mergeHistoryPage(v4, v5)
								HistoryPageToken = v5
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