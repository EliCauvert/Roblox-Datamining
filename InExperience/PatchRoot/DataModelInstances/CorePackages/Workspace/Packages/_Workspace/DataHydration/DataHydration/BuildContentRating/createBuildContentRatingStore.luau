local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local LocalizationService = game:GetService("LocalizationService")
local _ = require(Parent.HttpClient)
local SignalsModule = require(Parent.Signals)
local FFlagBuildExperienceUnreadService = require(Parent.SharedFlags).FFlagBuildExperienceUnreadService
local SignalsUtilsModule = require(Parent.SignalsUtils)
local CreateDataCacheModule = require(DataHydration.createDataCache)
local DataHydrationTypesModule = require(DataHydration.DataHydrationTypes)
local DataHydrationUtilsModule = require(DataHydration.DataHydrationUtils)
local GetUnreadStoreModule = require(DataHydration.CreatorAgentChat.getUnreadStore)
local RequestBuildContentRatingModule = require(DataHydration.CreatorAgentChat.BuildContentRating.requestBuildContentRating)

return function(p1)
	-- upvalues: CreateDataCacheModule (copy), SignalsUtilsModule (copy), DataHydrationUtilsModule (copy), SignalsModule (copy), RequestBuildContentRatingModule (copy), LocalizationService (copy), FFlagBuildExperienceUnreadService (copy), GetUnreadStoreModule (copy), DataHydrationTypesModule (copy)
	local Network = if p1 == nil then nil else p1.network
	local UnreadStore = if p1 == nil then nil else p1.unreadStore
	local DataCacheModule = CreateDataCacheModule()
	local SessionScopedSignal, SessionScopedSignal2 = SignalsUtilsModule.createSessionScopedSignal({})
	local SessionScopedSignal1, SessionScopedSignal2_1 = SignalsUtilsModule.createSessionScopedSignal(nil)
	local SessionScopedSignal3, SessionScopedSignal2_2 = SignalsUtilsModule.createSessionScopedSignal({})
	local t = {}
	local Count = 0;
	(p1 and p1.observeLocalPlayerUserId or DataHydrationUtilsModule.observeLocalPlayerUserId)(function()
		-- upvalues: Count (ref)
		Count += 1
	end)
	local t1 = {}
	
	local function isRatingListedAsUnread(p2, UniverseId): boolean
		local DataResult = p2.getCategory("game").data(false)
		
		if DataResult == nil then
			return false
		end
		local Text = tostring(UniverseId)
		
		for _, entry in DataResult.entries do
			if entry.universeId == Text and entry.reasons ~= nil and table.find(entry.reasons, "content_rating") ~= nil then
				return true
			end
		end
		return false
	end
	
	local function observe(RequestApplyResult, Callback: (any) -> ())
		-- upvalues: t1 (copy), SignalsModule (upval)
		local Flag = false
		local Callback1 = nil
		local _ = nil
		
		local function v40()
			-- upvalues: Flag (ref), t1 (upval), v40 (ref), Callback1 (ref), RequestApplyResult (copy)
			Flag = true
			t1[v40] = nil
			
			if Callback1 ~= nil then
				Callback1()
			end
			RequestApplyResult.dispose()
		end
		
		local function _(p3)
			-- upvalues: Flag (ref), v40 (ref), Callback (copy)
			if not Flag and p3.status ~= "pending" then
				v40()
				Callback(p3)
				
				return
			end
		end
		
		local StateResult = RequestApplyResult.state(false)
		
		if StateResult.status == "pending" then
			t1[v40] = true
			Callback1 = SignalsModule.createEffect(function(p3)
				-- upvalues: RequestApplyResult (copy), Flag (ref), v40 (ref), Callback (copy)
				local StateResult = RequestApplyResult.state(p3)
				
				if not Flag then
					if StateResult.status == "pending" then return end
					v40()
					Callback(StateResult)
				end
			end)
			
			return v40
		end
		if not Flag and StateResult.status ~= "pending" then
			v40()
			Callback(StateResult)
		end
		return v40
	end
	
	local function getTrack(UniverseId)
		-- upvalues: t (copy)
		local Entry = t[UniverseId]
		
		if Entry == nil then
			Entry = {
				issuedSeq = 0,
				appliedSeq = 0,
				watchers = 0,
				chatObservers = 0,
				pollThread = nil,
				capThread = nil,
				isPollCapped = false,
				isExpecting = false,
				staleRunId = nil,
				rejectedRunId = nil,
				isApplyPending = false,
				isAppliedUnconsumed = false,
				pollGeneration = 0,
				hasReadUnreadWithoutList = false,
				watchRequests = {}
			}
			t[UniverseId] = Entry
		end
		return Entry
	end
	
	local function _(Key, p3)
		-- upvalues: SessionScopedSignal (copy), SessionScopedSignal2 (copy)
		local Copy = table.clone(SessionScopedSignal(false))
		
		if p3 then
			Copy[Key] = true
		else
			Copy[Key] = nil
		end
		SessionScopedSignal2(Copy)
	end
	
	local _ = function(p3)
		-- upvalues: DataCacheModule (copy)
		return DataCacheModule.getItem((tostring(p3))).data(false)
	end
	
	local function requestRating(UniverseId, IsWatchersAbove, Callback)
		-- upvalues: getTrack (copy), Count (ref), RequestBuildContentRatingModule (upval), LocalizationService (upval), Network (copy), FFlagBuildExperienceUnreadService (upval), observe (copy), UnreadStore (copy), GetUnreadStoreModule (upval), isRatingListedAsUnread (copy), requestRating (copy), DataCacheModule (copy)
		local Track = getTrack(UniverseId)
		Track.issuedSeq += 1
		local IssuedSeq = Track.issuedSeq
		local Count1 = Count
		local Text = tostring(UniverseId)
		local IsWatchersAbove1 = FFlagBuildExperienceUnreadService and IsWatchersAbove
		local Flag = false
		local ObserveResult = observe(RequestBuildContentRatingModule.requestGet({
			universeId = UniverseId,
			localeCode = LocalizationService.RobloxLocaleId,
			markViewed = IsWatchersAbove,
			network = Network
		}), function(p3)
			-- upvalues: IsWatchersAbove1 (copy), UnreadStore (upval), GetUnreadStoreModule (upval), Track (copy), isRatingListedAsUnread (upval), UniverseId (copy), Flag (ref), getTrack (upval), requestRating (upval), Count1 (copy), Count (upval), IssuedSeq (copy), DataCacheModule (upval), Text (copy), Callback (copy)
			local IsRating: boolean = p3.status == "succeeded" and (p3.result ~= nil and p3.result.state == "rating")
			
			if IsWatchersAbove1 and not IsRating then
				local UnreadStore1 = UnreadStore or GetUnreadStoreModule(false)
				local NoHasReadUnreadWithoutList: boolean = UnreadStore1.getCategory("game").data(false) == nil and not Track.hasReadUnreadWithoutList
				
				if NoHasReadUnreadWithoutList then
					Track.hasReadUnreadWithoutList = true
				end
				if NoHasReadUnreadWithoutList or isRatingListedAsUnread(UnreadStore1, UniverseId) then
					UnreadStore1.refreshCategory("game", "Rating")
					UnreadStore1.refreshSummary("Rating")
				end
			end
			if not Flag then
				if Count1 == Count and Track.appliedSeq <= IssuedSeq then
					if p3.status == "succeeded" and p3.result ~= nil then
						Track.appliedSeq = IssuedSeq
						
						if Track.isApplyPending and p3.result.state == "applied" then
							Track.isApplyPending = false
							Track.isAppliedUnconsumed = true
						end
						DataCacheModule.replaceItem(Text, p3.result)
					else
						DataCacheModule.markItemsAsFailed({ Text })
					end
				end
				if Callback ~= nil then
					local StatusCode = if p3.response == nil then nil else p3.response.statusCode
					Callback(DataCacheModule.getItem((tostring(UniverseId))).data(false), p3.status ~= "succeeded" and (StatusCode ~= nil and (StatusCode >= 400 and StatusCode < 500 and (StatusCode ~= 408 and StatusCode ~= 429))))
				end
				return
			elseif not IsRating and getTrack(UniverseId).watchers == 0 then
				requestRating(UniverseId, false, nil)
			end
		end)
		
		return if IsWatchersAbove1 then function()
			-- upvalues: Flag (ref)
			Flag = true
		end else ObserveResult
	end
	
	local _ = function(p3)
		if p3.pollThread ~= nil then
			task.cancel(p3.pollThread)
			p3.pollThread = nil
		end
		if p3.capThread ~= nil then
			task.cancel(p3.capThread)
			p3.capThread = nil
		end
	end
	
	local _ = function(p3)
		if p3.pollThread ~= nil then
			task.cancel(p3.pollThread)
			p3.pollThread = nil
		end
		if p3.capThread ~= nil then
			task.cancel(p3.capThread)
			p3.capThread = nil
		end
		p3.pollGeneration += 1
		
		for watchRequest in p3.watchRequests do
			watchRequest()
		end
		table.clear(p3.watchRequests)
	end
	
	local Callback = nil
	
	local _ = function(p4, p5): boolean
		return if p4.isExpecting then p5.state == "none" or p5.runId ~= nil and p5.runId == p4.staleRunId else false
	end
	
	local _ = function(p4): boolean
		return p4.watchers > 0 or p4.chatObservers > 0
	end
	
	local function scheduleNextPoll(UniverseId, p4)
		-- upvalues: getTrack (copy), Callback (ref)
		local Track = getTrack(UniverseId)
		
		if p4 ~= nil and not (if Track.isExpecting then p4.state == "none" or p4.runId ~= nil and p4.runId == Track.staleRunId else false) then
			Track.isExpecting = false
		end
		local IsWatchersAbove = Track.watchers > 0
		local IsRunIdMatch: boolean = p4 ~= nil and (p4.state == "ready" and (p4.runId ~= nil and p4.runId == Track.rejectedRunId))
		
		if p4 ~= nil and not IsRunIdMatch then
			Track.rejectedRunId = nil
		end
		local v1: boolean = p4 == nil or (p4.state == "rating" or (p4.state == "applying" or (IsWatchersAbove and p4.state == "ready" and not p4.viewed or ((if Track.isExpecting then p4.state == "none" or p4.runId ~= nil and p4.runId == Track.staleRunId else false) or IsWatchersAbove and IsRunIdMatch))))
		
		if (Track.watchers > 0 or Track.chatObservers > 0) and not Track.isPollCapped and v1 then
			Track.pollThread = task.delay(5, function()
				-- upvalues: Track (copy), Callback (upval), UniverseId (copy)
				Track.pollThread = nil
				Callback(UniverseId)
			end)
			
			return
		end
		if Track.pollThread ~= nil then
			task.cancel(Track.pollThread)
			Track.pollThread = nil
		end
		if Track.capThread ~= nil then
			task.cancel(Track.capThread)
			Track.capThread = nil
		end
	end
	
	Callback = function(UniverseId)
		-- upvalues: getTrack (copy), requestRating (copy), scheduleNextPoll (copy)
		local Track = getTrack(UniverseId)
		local PollGeneration = Track.pollGeneration
		local v1 = nil
		local Flag = false
		v1 = requestRating(UniverseId, Track.watchers > 0, function(p4, p5)
			-- upvalues: Flag (ref), v1 (ref), Track (copy), PollGeneration (copy), scheduleNextPoll (upval), UniverseId (copy)
			Flag = true
			
			if v1 ~= nil then
				Track.watchRequests[v1] = nil
			end
			if PollGeneration ~= Track.pollGeneration then return end
			if p5 then
				if Track.pollThread ~= nil then
					task.cancel(Track.pollThread)
					Track.pollThread = nil
				end
				if Track.capThread ~= nil then
					task.cancel(Track.capThread)
					Track.capThread = nil
					
					return
				end
			else
				scheduleNextPoll(UniverseId, p4)
			end
		end)
		
		if not Flag and v1 ~= nil then
			Track.watchRequests[v1] = true
		end
	end
	
	local function startPolling(UniverseId, p4)
		-- upvalues: getTrack (copy), scheduleNextPoll (copy), Callback (ref)
		local Track = getTrack(UniverseId)
		
		if Track.watchers <= 0 and Track.chatObservers <= 0 then return end
		if Track.pollThread ~= nil then
			task.cancel(Track.pollThread)
			Track.pollThread = nil
		end
		if Track.capThread ~= nil then
			task.cancel(Track.capThread)
			Track.capThread = nil
		end
		Track.pollGeneration += 1
		Track.isPollCapped = false
		Track.capThread = task.delay(180, function()
			-- upvalues: Track (copy)
			Track.capThread = nil
			Track.isPollCapped = true
			Track.isExpecting = false
			Track.rejectedRunId = nil
			
			if Track.pollThread ~= nil then
				task.cancel(Track.pollThread)
				Track.pollThread = nil
			end
		end)
		
		if p4 == nil then
			Callback(UniverseId)
			
			return
		else
			scheduleNextPoll(UniverseId, p4)
		end
	end
	
	return {
		getRating = function(p4)
			-- upvalues: DataCacheModule (copy)
			return (DataCacheModule.getItem((tostring(p4))))
		end,
		getIsAccepting = SessionScopedSignal,
		getAcceptFailure = SessionScopedSignal1,
		clearAcceptFailure = function()
			-- upvalues: SessionScopedSignal2_1 (copy)
			SessionScopedSignal2_1(nil)
		end,
		getIsForbidden = SessionScopedSignal3,
		refresh = function(UniverseId, Callback)
			-- upvalues: requestRating (copy), getTrack (copy), startPolling (copy)
			return (requestRating(UniverseId, false, function(p4, p5)
				-- upvalues: getTrack (upval), UniverseId (copy), startPolling (upval), Callback (copy)
				local Track = getTrack(UniverseId)
				
				if (p4 ~= nil or Track.isExpecting) and not p5 and ((Track.watchers > 0 or Track.chatObservers > 0) and Track.pollThread == nil and next(Track.watchRequests) == nil) then
					local NoViewed: boolean = Track.watchers > 0 and (p4 ~= nil and (p4.state == "ready" and not p4.viewed))
					startPolling(UniverseId, if NoViewed then nil else p4)
				end
				if Callback ~= nil then
					Callback()
				end
			end))
		end,
		expectRating = function(p4)
			-- upvalues: getTrack (copy), DataCacheModule (copy), startPolling (copy)
			local Track = getTrack(p4)
			local DataResult = DataCacheModule.getItem((tostring(p4))).data(false)
			Track.isExpecting = true
			Track.staleRunId = if DataResult == nil then nil else DataResult.runId
			startPolling(p4, nil)
		end,
		takeAppliedAfterAccept = function(p4)
			-- upvalues: getTrack (copy)
			local Track = getTrack(p4)
			Track.isAppliedUnconsumed = false
			
			return Track.isAppliedUnconsumed
		end,
		watch = function(UniverseId)
			-- upvalues: getTrack (copy), startPolling (copy), SessionScopedSignal1 (copy), SessionScopedSignal2_1 (copy)
			local Track = getTrack(UniverseId)
			Track.watchers += 1
			
			if Track.watchers == 1 then
				startPolling(UniverseId, nil)
			end
			local Flag = false
			
			return function()
				-- upvalues: Flag (ref), Track (copy), SessionScopedSignal1 (upval), UniverseId (copy), SessionScopedSignal2_1 (upval)
				if Flag then return end
				Flag = true
				Track.watchers -= 1
				
				if Track.watchers > 0 then return end
				if Track.pollThread ~= nil then
					task.cancel(Track.pollThread)
					Track.pollThread = nil
				end
				if Track.capThread ~= nil then
					task.cancel(Track.capThread)
					Track.capThread = nil
				end
				Track.pollGeneration += 1
				
				for watchRequest in Track.watchRequests do
					watchRequest()
				end
				table.clear(Track.watchRequests)
				local SessionScopedSignalResult = SessionScopedSignal1(false)
				
				if SessionScopedSignalResult ~= nil and SessionScopedSignalResult.universeId == UniverseId then
					SessionScopedSignal2_1(nil)
				end
			end
		end,
		observeInChat = function(p4)
			-- upvalues: getTrack (copy)
			local Track = getTrack(p4)
			Track.chatObservers += 1
			local Flag = false
			
			return function()
				-- upvalues: Flag (ref), Track (copy)
				if Flag then return end
				Flag = true
				Track.chatObservers -= 1
				
				if Track.watchers > 0 or Track.chatObservers > 0 then return end
				if Track.pollThread ~= nil then
					task.cancel(Track.pollThread)
					Track.pollThread = nil
				end
				if Track.capThread ~= nil then
					task.cancel(Track.capThread)
					Track.capThread = nil
				end
				Track.pollGeneration += 1
				
				for watchRequest in Track.watchRequests do
					watchRequest()
				end
				table.clear(Track.watchRequests)
			end
		end,
		accept = function(UniverseId, Callback)
			-- upvalues: DataCacheModule (copy), SessionScopedSignal (copy), SessionScopedSignal2 (copy), getTrack (copy), SessionScopedSignal2_1 (copy), startPolling (copy), Count (ref), RequestBuildContentRatingModule (upval), Network (copy), observe (copy), requestRating (copy), DataHydrationTypesModule (upval), SessionScopedSignal3 (copy), SessionScopedSignal2_2 (copy)
			local DataResult = DataCacheModule.getItem((tostring(UniverseId))).data(false)
			
			if not SessionScopedSignal(false)[UniverseId] and DataResult ~= nil and DataResult.state == "ready" then
				local Copy = table.clone(SessionScopedSignal(false))
				Copy[UniverseId] = true
				SessionScopedSignal2(Copy)
				getTrack(UniverseId).isExpecting = false
				
				local function _(Outcome, p5, p6)
					-- upvalues: UniverseId (copy), SessionScopedSignal (upval), SessionScopedSignal2 (upval), getTrack (upval), SessionScopedSignal2_1 (upval), Callback (copy), startPolling (upval)
					local Copy = table.clone(SessionScopedSignal(false))
					Copy[UniverseId] = nil
					SessionScopedSignal2(Copy)
					
					if Outcome ~= "accepted" and getTrack(UniverseId).watchers > 0 then
						SessionScopedSignal2_1({ universeId = UniverseId, outcome = Outcome })
					end
					if Callback ~= nil then
						Callback(Outcome, p5)
					end
					if p6 ~= nil then
						startPolling(UniverseId, p6)
					end
				end
				
				local Count1 = Count
				observe(RequestBuildContentRatingModule.requestApply({
					universeId = UniverseId,
					runId = DataResult.runId,
					network = Network
				}), function(p5)
					-- upvalues: Count1 (copy), Count (upval), DataResult (copy), getTrack (upval), UniverseId (copy), DataCacheModule (upval), SessionScopedSignal (upval), SessionScopedSignal2 (upval), Callback (copy), startPolling (upval), requestRating (upval), DataHydrationTypesModule (upval), SessionScopedSignal2_1 (upval), SessionScopedSignal3 (upval), SessionScopedSignal2_2 (upval)
					if Count1 ~= Count then return end
					if p5.status == "succeeded" then
						local config = {
							state = "applying",
							viewed = true,
							runId = DataResult.runId,
							displayName = DataResult.displayName
						}
						local Track = getTrack(UniverseId)
						Track.issuedSeq += 1
						Track.appliedSeq = Track.issuedSeq
						Track.isApplyPending = true
						DataCacheModule.replaceItem(tostring(UniverseId), config)
						local Copy = table.clone(SessionScopedSignal(false))
						Copy[UniverseId] = nil
						SessionScopedSignal2(Copy)
						
						if Callback ~= nil then
							Callback("accepted", nil)
						end
						if config ~= nil then
							startPolling(UniverseId, config)
						end
						return
					else
						local StatusCode = if p5.response == nil then nil else p5.response.statusCode
						
						if StatusCode == 504 or StatusCode == nil then
							local function reconcile(p6)
								-- upvalues: requestRating (upval), UniverseId (upval), getTrack (upval), Count1 (upval), Count (upval), DataCacheModule (upval), DataHydrationTypesModule (upval), StatusCode (copy), SessionScopedSignal (upval), SessionScopedSignal2 (upval), Callback (upval), startPolling (upval), reconcile (copy), SessionScopedSignal2_1 (upval)
								requestRating(UniverseId, getTrack(UniverseId).watchers > 0, function(p7)
									-- upvalues: Count1 (upval), Count (upval), DataCacheModule (upval), UniverseId (upval), DataHydrationTypesModule (upval), StatusCode (upval), SessionScopedSignal (upval), SessionScopedSignal2 (upval), Callback (upval), startPolling (upval), p6 (copy), reconcile (upval), getTrack (upval), SessionScopedSignal2_1 (upval)
									if Count1 ~= Count then return end
									local IsStatusResultMatch = DataCacheModule.getItem((tostring(UniverseId))).status(false) == DataHydrationTypesModule.DataStatus.Ready
									
									if IsStatusResultMatch and p7 ~= nil and (p7.state == "applying" or p7.state == "applied") then
										local Copy = table.clone(SessionScopedSignal(false))
										Copy[UniverseId] = nil
										SessionScopedSignal2(Copy)
										
										if Callback ~= nil then
											Callback("accepted", StatusCode)
										end
										if p7 ~= nil then
											startPolling(UniverseId, p7)
											
											return
										end
									else
										if not IsStatusResultMatch and p6 < 3 then
											task.delay(5, function()
												-- upvalues: Count1 (upval), Count (upval), reconcile (upval), p6 (upval)
												if Count1 == Count then
													reconcile(p6 + 1)
													
													return
												end
											end)
											
											return
										end
										if IsStatusResultMatch then
											getTrack(UniverseId).isApplyPending = false
										end
										local Copy = table.clone(SessionScopedSignal(false))
										Copy[UniverseId] = nil
										SessionScopedSignal2(Copy)
										
										if getTrack(UniverseId).watchers > 0 then
											SessionScopedSignal2_1({ outcome = "error", universeId = UniverseId })
										end
										if Callback ~= nil then
											Callback("error", StatusCode)
										end
									end
								end)
							end
							
							getTrack(UniverseId).isApplyPending = true
							local v1 = 1
							requestRating(UniverseId, getTrack(UniverseId).watchers > 0, function(p6)
								-- upvalues: Count1 (upval), Count (upval), DataCacheModule (upval), UniverseId (upval), DataHydrationTypesModule (upval), StatusCode (copy), SessionScopedSignal (upval), SessionScopedSignal2 (upval), Callback (upval), startPolling (upval), v1 (copy), reconcile (copy), getTrack (upval), SessionScopedSignal2_1 (upval)
								if Count1 ~= Count then return end
								local IsStatusResultMatch = DataCacheModule.getItem((tostring(UniverseId))).status(false) == DataHydrationTypesModule.DataStatus.Ready
								
								if IsStatusResultMatch and p6 ~= nil and (p6.state == "applying" or p6.state == "applied") then
									local Copy = table.clone(SessionScopedSignal(false))
									Copy[UniverseId] = nil
									SessionScopedSignal2(Copy)
									
									if Callback ~= nil then
										Callback("accepted", StatusCode)
									end
									if p6 ~= nil then
										startPolling(UniverseId, p6)
										
										return
									end
								else
									if not IsStatusResultMatch and v1 < 3 then
										task.delay(5, function()
											-- upvalues: Count1 (upval), Count (upval), reconcile (upval), v1 (upval)
											if Count1 == Count then
												reconcile(v1 + 1)
												
												return
											end
										end)
										
										return
									end
									if IsStatusResultMatch then
										getTrack(UniverseId).isApplyPending = false
									end
									local Copy = table.clone(SessionScopedSignal(false))
									Copy[UniverseId] = nil
									SessionScopedSignal2(Copy)
									
									if getTrack(UniverseId).watchers > 0 then
										SessionScopedSignal2_1({ outcome = "error", universeId = UniverseId })
									end
									if Callback ~= nil then
										Callback("error", StatusCode)
									end
								end
							end)
							
							return
						end
						if StatusCode == 409 then
							getTrack(UniverseId).rejectedRunId = DataResult.runId
							local Copy = table.clone(SessionScopedSignal(false))
							Copy[UniverseId] = nil
							SessionScopedSignal2(Copy)
							
							if getTrack(UniverseId).watchers > 0 then
								SessionScopedSignal2_1({ outcome = "stale", universeId = UniverseId })
							end
							if Callback ~= nil then
								Callback("stale", StatusCode)
							end
							startPolling(UniverseId, nil)
							
							return
						else
							if StatusCode == 403 then
								local Copy = table.clone(SessionScopedSignal3(false))
								Copy[UniverseId] = true
								SessionScopedSignal2_2(Copy)
								local Copy1 = table.clone(SessionScopedSignal(false))
								Copy1[UniverseId] = nil
								SessionScopedSignal2(Copy1)
								
								if getTrack(UniverseId).watchers > 0 then
									SessionScopedSignal2_1({ outcome = "forbidden", universeId = UniverseId })
								end
								if Callback ~= nil then
									Callback("forbidden", StatusCode)
									
									return
								end
							else
								local Copy = table.clone(SessionScopedSignal(false))
								Copy[UniverseId] = nil
								SessionScopedSignal2(Copy)
								
								if getTrack(UniverseId).watchers > 0 then
									SessionScopedSignal2_1({ outcome = "error", universeId = UniverseId })
								end
								if Callback ~= nil then
									Callback("error", StatusCode)
								end
							end
						end
					end
				end)
				
				return
			end
		end
	}
end