-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 35.4ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local MomentsCommonModule = require(Parent.MomentsCommon)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagMomentsOptimisticProfilePending = SharedFlagsModule.FFlagMomentsOptimisticProfilePending
local FFlagMomentsDeferAvatarPostsHydration = SharedFlagsModule.FFlagMomentsDeferAvatarPostsHydration
local FFlagMomentsStatsDeepLink = SharedFlagsModule.FFlagMomentsStatsDeepLink
local CreatePendingFeedOverlayModule = require(script.Parent.createPendingFeedOverlay)
local GetDeletedMomentsStoreModule = require(Moments.Stores.GetDeletedMomentsStore)
local FFlagMomentsParentTimeLimit = MomentsCommonModule.Flags.FFlagMomentsParentTimeLimit
local Analytics = MomentsCommonModule.Analytics
local RecommendationSource = MomentsCommonModule.Analytics.RecommendationSource
local MomentsSurfaceLoadManager = MomentsCommonModule.Performance.MomentsSurfaceLoadManager
local _ = require(script.Parent.FeedTypes)
local CreatePagerStoreModule = require(Moments.Components.VerticalPager.createPagerStore)
local FFlagMomentsModeratedMomentPageModule = require(Moments.Flags.FFlagMomentsModeratedMomentPage)
local FFlagMomentsFixTappedMomentIndexModule = require(Moments.Flags.FFlagMomentsFixTappedMomentIndex)
local CreateSignalFunction = SignalsModule.createSignal
local SkeletonInfo = { kind = "skeleton" }
local EndStateInfo = { kind = "endState" }
local CaughtUpInfo = { kind = "caughtUp" }

local function isTerminalPage(p1): boolean --[[ Line: 64 | Recovered 2 calls inlined by the compiler ]]
	return p1.kind == "endState" or p1.kind == "caughtUp"
end

local function isSentinel(p1): boolean
	-- upvalues: isTerminalPage (copy)
	return p1.kind == "skeleton" or isTerminalPage(p1)
end

return function(p1, Callback1, p2, p3, p4)
	-- upvalues: CreatePagerStoreModule (copy), FFlagMomentsOptimisticProfilePending (copy), CreatePendingFeedOverlayModule (copy), CreateSignalFunction (copy), Analytics (copy), FFlagMomentsParentTimeLimit (copy), EndStateInfo (copy), CaughtUpInfo (copy), SignalsExperimentalModule (copy), FFlagMomentsStatsDeepLink (copy), FFlagMomentsFixTappedMomentIndexModule (copy), SkeletonInfo (copy), MomentsSurfaceLoadManager (copy), Parent (copy), RecommendationSource (copy), FFlagMomentsModeratedMomentPageModule (copy), isTerminalPage (copy), SignalsModule (copy), GetDeletedMomentsStoreModule (copy), FFlagMomentsDeferAvatarPostsHydration (copy)
	local IsEndsWithCaughtUp = p1.endsWithCaughtUp == true
	local PagerStoreModule = CreatePagerStoreModule()
	local PendingFeedOverlayModule = if FFlagMomentsOptimisticProfilePending and p1.getPendingItems ~= nil then CreatePendingFeedOverlayModule() else nil
	local Callback = nil
	local Flag = false
	local InitialMomentId = nil
	local Signal, Signal2 = CreateSignalFunction(nil)
	local Loading, Loading2 = CreateSignalFunction("Loading")
	local Status = "Loading"
	local Signal1, Signal2_1 = CreateSignalFunction(nil)
	local Signal3, Signal2_2 = CreateSignalFunction(true)
	local Signal4, Signal2_3 = CreateSignalFunction(false)
	local RecommendationSource1 = p1.recommendationSource or "Unknown"
	local NextCursor = nil
	local Flag1 = false
	local Flag2 = false
	local Flag3 = false
	local Callback2 = nil
	local SessionGeneration = nil
	local A = 0
	local Count = 0
	local T = {}
	local v1 = p3
	local Signal5, Signal2_4 = CreateSignalFunction(false)
	local Signal2_5 = nil
	local Signal6
	Signal6, Signal2_5 = CreateSignalFunction(false)
	local Tbl = {}
	
	local function stripTrailingSkeleton() --[[ Line: 195 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: PagerStoreModule (copy)
		local Items = PagerStoreModule.getItems(false)
		local Item = Items[#Items]
		
		if Item ~= nil and Item.kind == "skeleton" then
			PagerStoreModule.removeItem(#Items)
		end
	end
	
	local function dedupeAndTrack(Items)
		-- upvalues: Callback1 (copy), T (ref), Analytics (upval), RecommendationSource1 (copy)
		if Callback1 == nil then
			return Items
		end
		local List = {}
		
		for _, Item in Items do
			local Success, Result = pcall(Callback1, Item)
			
			if not Success then
				Analytics.reportMomentsFeedItemFiltered("malformed", RecommendationSource1)
				continue
			end
			if Result == nil or Result == "" then
				table.insert(List, Item)
			elseif T[Result] then
				Analytics.reportMomentsFeedItemFiltered("duplicate", RecommendationSource1)
			else
				T[Result] = true
				table.insert(List, Item)
			end
		end
		return List
	end
	
	local function countRealItems(Items): number --[[ Line: 242 | Recovered 15 calls inlined by the compiler ]]
		local Count = 0
		
		for _, Item in Items do
			if Item.kind ~= "skeleton" and (Item.kind ~= "endState" and Item.kind ~= "caughtUp") then
				Count += 1
			end
		end
		return Count
	end
	
	local function publishStatus() --[[ Line: 252 | Recovered 10 calls inlined by the compiler ]]
		-- upvalues: Status (ref), FFlagMomentsParentTimeLimit (upval), Flag3 (ref), PendingFeedOverlayModule (copy), PagerStoreModule (copy), Loading2 (copy), countRealItems (copy)
		local LoadingMore: string = Status
		
		if FFlagMomentsParentTimeLimit and Flag3 then
			LoadingMore = "LimitReached"
		elseif PendingFeedOverlayModule ~= nil then
			if countRealItems(PagerStoreModule.getItems(false)) > 0 then
				LoadingMore = if Status == "LoadingMore" then "LoadingMore" else "Loaded"
			elseif Status == "Loaded" then
				LoadingMore = "Empty"
			end
		end
		Loading2(LoadingMore)
	end
	
	local function setStatus(Value) --[[ Line: 266 | Recovered 8 calls inlined by the compiler ]]
		-- upvalues: Status (ref), FFlagMomentsParentTimeLimit (upval), Flag3 (ref), PendingFeedOverlayModule (copy), PagerStoreModule (copy), Loading2 (copy), countRealItems (copy), publishStatus (copy)
		Status = Value
		publishStatus()
	end
	
	local function getRetainedItems()
		-- upvalues: PagerStoreModule (copy), Tbl (copy)
		local Copy = table.clone(PagerStoreModule.getItems(false))
		
		for _, Value in Tbl do
			table.insert(Copy, Value)
		end
		return Copy
	end
	
	local function maybeAppendEndState()
		-- upvalues: v1 (ref), Signal5 (copy), PagerStoreModule (copy), Tbl (copy), Signal2_5 (ref), Signal3 (copy), Signal2_4 (copy), EndStateInfo (upval), countRealItems (copy)
		if v1 == nil or Signal5(false) then return end
		local Items = PagerStoreModule.getItems(false)
		if countRealItems(Items) < v1 then return end
		if v1 < countRealItems(Items) then
			local List = {}
			local Count = 0
			
			for _, Item in Items do
				if Item.kind ~= "skeleton" and (Item.kind ~= "endState" and Item.kind ~= "caughtUp") then
					if Count < v1 then
						Count += 1
						table.insert(List, Item)
					else
						table.insert(Tbl, Item)
					end
				end
			end
			PagerStoreModule.setItems(List)
		end
		assert(Signal2_5, "end-state fixes require the eligibility signal")(Signal3(false) or #Tbl > 0)
		Signal2_4(true)
		PagerStoreModule.addItems({ EndStateInfo })
	end
	
	local function appendTerminalPage()
		-- upvalues: PagerStoreModule (copy), IsEndsWithCaughtUp (copy), Signal3 (copy), Tbl (copy), v1 (ref), CaughtUpInfo (upval), maybeAppendEndState (copy), countRealItems (copy)
		local Items = PagerStoreModule.getItems(false)
		
		if IsEndsWithCaughtUp and (not Signal3(false) and #Tbl == 0) then
			local Flag = false
			
			if v1 == nil then
				Flag = true
			else
				if countRealItems(Items) <= v1 then
					Flag = true
				end
			end
			if Flag then
				local Item = Items[#Items]
				
				if Item ~= nil and (Item.kind ~= "skeleton" and (Item.kind ~= "endState" and Item.kind ~= "caughtUp")) then
					PagerStoreModule.addItems({ CaughtUpInfo })
				end
				return
			end
		end
		maybeAppendEndState()
	end
	
	local function commitItems(p5)
		-- upvalues: PendingFeedOverlayModule (copy), PagerStoreModule (copy), Tbl (copy), SignalsExperimentalModule (upval), Callback1 (copy), T (ref)
		if PendingFeedOverlayModule == nil then
			PagerStoreModule.setItems(p5)
			
			return
		end
		local CurrentItem = PagerStoreModule.getCurrentItem(false)
		local IdentityResult = if CurrentItem == nil then nil else PendingFeedOverlayModule.identity(CurrentItem)
		local RetireMissingFunction: (any) -> () = PendingFeedOverlayModule.retireMissing
		local Copy = table.clone(PagerStoreModule.getItems(false))
		
		for i, Value in Tbl do
			table.insert(Copy, Value)
		end
		RetireMissingFunction(Copy)
		local MergeResult = PendingFeedOverlayModule.merge(p5)
		SignalsExperimentalModule.batch(function()
			-- upvalues: PagerStoreModule (upval), MergeResult (copy), PendingFeedOverlayModule (upval), IdentityResult (copy)
			PagerStoreModule.setItems(MergeResult)
			
			for i, Value in MergeResult do
				local IdentityResult1 = PendingFeedOverlayModule.identity(Value)
				
				if IdentityResult ~= nil and IdentityResult1 == IdentityResult then
					PagerStoreModule.goToItem(i)
				end
			end
		end)
		
		if Callback1 ~= nil then
			for _, Value1 in MergeResult do
				if Value1.kind == "moment" then
					local i = Callback1(Value1)
					
					if i ~= nil then
						T[i] = true
					end
				end
			end
		end
	end
	
	local function findMomentIndex(InitialMomentId)
		-- upvalues: PendingFeedOverlayModule (copy), PagerStoreModule (copy)
		if InitialMomentId == nil then
			return nil
		end
		local InitialIdentityResolutionRequiresThePendingOverlay = assert(PendingFeedOverlayModule, "initial identity resolution requires the pending overlay")
		
		for i, Value in PagerStoreModule.getItems(false) do
			if Value.kind == "moment" and (InitialIdentityResolutionRequiresThePendingOverlay.identity(Value) == InitialMomentId or Value.moment.momentId == InitialMomentId) then
				return i
			elseif Value.kind == "unavailableMoment" and Value.targetId == InitialMomentId then
				return i
			end
		end
		return nil
	end
	
	local function isInitialMoment(p6): boolean
		-- upvalues: FFlagMomentsStatsDeepLink (upval), InitialMomentId (ref), p1 (copy), PendingFeedOverlayModule (copy)
		if FFlagMomentsStatsDeepLink and InitialMomentId ~= nil and (p6.kind == "moment" or p6.kind == "avatarMoment") and p6.moment.momentId == InitialMomentId then
			return true
		else
			local InitialMomentId1 = p1.initialMomentId
			
			return InitialMomentId1 ~= nil and (p6.kind == "moment" or p6.kind == "avatarMoment") and (p6.moment.momentId == InitialMomentId1 or PendingFeedOverlayModule ~= nil and PendingFeedOverlayModule.identity(p6) == InitialMomentId1)
		end
	end
	
	local function resolveInitialIndex(p6)
		-- upvalues: findMomentIndex (copy), p1 (copy), Signal2 (copy), FFlagMomentsFixTappedMomentIndexModule (upval), Flag (ref), PagerStoreModule (copy)
		local MomentIndex = findMomentIndex(p1.initialMomentId)
		
		if MomentIndex ~= nil or p6 then
			Signal2(MomentIndex)
			
			if FFlagMomentsFixTappedMomentIndexModule and MomentIndex ~= nil and not Flag then
				Flag = true
				PagerStoreModule.goToItem(MomentIndex)
			end
		end
	end
	
	local function runFetch(IsCountMatch, p6)
		-- upvalues: Flag2 (ref), Signal3 (copy), FFlagMomentsParentTimeLimit (upval), Flag3 (ref), Count (ref), Flag1 (ref), Signal2_3 (copy), Analytics (upval), RecommendationSource1 (copy), Signal2_1 (copy), commitItems (copy), SkeletonInfo (upval), PendingFeedOverlayModule (copy), findMomentIndex (copy), p1 (copy), Signal2 (copy), FFlagMomentsFixTappedMomentIndexModule (upval), Flag (ref), PagerStoreModule (copy), Status (ref), Loading2 (copy), v1 (ref), p3 (copy), Signal2_4 (copy), Signal2_5 (ref), Tbl (copy), p2 (copy), MomentsSurfaceLoadManager (upval), SessionGeneration (ref), NextCursor (ref), p4 (copy), Parent (upval), T (ref), dedupeAndTrack (copy), FFlagMomentsStatsDeepLink (upval), RecommendationSource (upval), InitialMomentId (ref), SignalsExperimentalModule (upval), A (ref), Signal2_2 (copy), FFlagMomentsModeratedMomentPageModule (upval), IsEndsWithCaughtUp (copy), appendTerminalPage (copy), countRealItems (copy), publishStatus (copy), stripTrailingSkeleton (copy), setStatus (copy)
		if Flag2 then return end
		if not IsCountMatch and not Signal3(false) then return end
		if FFlagMomentsParentTimeLimit and Flag3 then return end
		Count += 1
		local Count1: number = Count
		Flag1 = true
		Signal2_3(false)
		local SessionGeneration1 = nil
		
		if IsCountMatch then
			Analytics.reportMomentsFeedLoadAttempt(RecommendationSource1)
			Signal2_1(nil)
			commitItems({ SkeletonInfo })
			
			if PendingFeedOverlayModule ~= nil then
				local MomentIndex = findMomentIndex(p1.initialMomentId)
				
				if MomentIndex ~= nil then
					Signal2(MomentIndex)
					
					if FFlagMomentsFixTappedMomentIndexModule and MomentIndex ~= nil and not Flag then
						Flag = true
						PagerStoreModule.goToItem(MomentIndex)
					end
				end
			end
			setStatus("Loading")
			v1 = p3
			Signal2_4(false)
			assert(Signal2_5, "end-state fixes require the eligibility signal")(false)
			table.clear(Tbl)
			
			if p2 then
				MomentsSurfaceLoadManager.start()
				MomentsSurfaceLoadManager.primaryDataStarted()
				MomentsSurfaceLoadManager.primaryDataNetworkFetch()
				SessionGeneration1 = MomentsSurfaceLoadManager.getSessionGeneration()
				
				if FFlagMomentsParentTimeLimit then
					SessionGeneration = SessionGeneration1
				end
			end
		else
			Analytics.reportMomentsFeedLoadMore("attempted", RecommendationSource1)
			
			if not p6 then
				PagerStoreModule.addItems({ SkeletonInfo })
			end
			setStatus("LoadingMore")
		end
		local NextCursor1 = if IsCountMatch then nil else NextCursor
		task.spawn(function()
			-- upvalues: p1 (upval), NextCursor1 (copy), Flag2 (upval), Count1 (copy), Count (upval), Flag1 (upval), p2 (upval), IsCountMatch (copy), SessionGeneration1 (ref), MomentsSurfaceLoadManager (upval), FFlagMomentsParentTimeLimit (upval), p4 (upval), Parent (upval), PendingFeedOverlayModule (upval), commitItems (upval), findMomentIndex (upval), Signal2 (upval), FFlagMomentsFixTappedMomentIndexModule (upval), Flag (upval), PagerStoreModule (upval), Flag3 (upval), Status (upval), Loading2 (upval), Analytics (upval), RecommendationSource1 (upval), T (upval), dedupeAndTrack (upval), FFlagMomentsStatsDeepLink (upval), RecommendationSource (upval), InitialMomentId (upval), SignalsExperimentalModule (upval), NextCursor (upval), A (upval), Signal2_2 (upval), FFlagMomentsModeratedMomentPageModule (upval), p3 (upval), IsEndsWithCaughtUp (upval), appendTerminalPage (upval), Signal2_1 (upval), Signal2_3 (upval), stripTrailingSkeleton (upval), countRealItems (upval), publishStatus (upval), setStatus (upval)
			local Success, Result = pcall(p1.fetchAsync, NextCursor1)
			
			if Flag2 or Count1 ~= Count then return end
			Flag1 = false
			local IsSessionGenerationMatch: boolean = p2 and (IsCountMatch and (SessionGeneration1 ~= nil and MomentsSurfaceLoadManager.getSessionGeneration() == SessionGeneration1))
			
			if IsSessionGenerationMatch then
				MomentsSurfaceLoadManager.primaryDataResponseReceived()
			end
			local v2 = if FFlagMomentsParentTimeLimit and not Success and p4 ~= nil then require(Parent.DataHydration.MomentsParseMomentsLimitError)(Result) else nil
			
			if v2 == nil then
				local Result1 = if Success and type(Result) == "table" and type(Result.items) == "table" then Result else nil
				
				if Result1 == nil then
					if IsCountMatch then
						if PendingFeedOverlayModule == nil then
							PagerStoreModule.reset()
						else
							commitItems({})
							local v3 = findMomentIndex(p1.initialMomentId)
							Signal2(v3)
							
							if FFlagMomentsFixTappedMomentIndexModule and v3 ~= nil and not Flag then
								Flag = true
								PagerStoreModule.goToItem(v3)
							end
						end
						Signal2_1(if Success then "Malformed feed batch" else tostring(Result))
						setStatus("Failed")
						Analytics.reportMomentsFeedState("failed", RecommendationSource1, if Success then "malformedResponse" else "requestFailed")
						
						if IsSessionGenerationMatch then
							MomentsSurfaceLoadManager.abort("failed")
							
							return
						end
					else
						stripTrailingSkeleton()
						Signal2_3(true)
						setStatus(if PagerStoreModule.getCount(false) == 0 then "Empty" else "Loaded")
						Analytics.reportMomentsFeedLoadMore("failed", RecommendationSource1, if Success then "malformedResponse" else "requestFailed")
					end
				else
					local v4 = nil
					
					if IsCountMatch then
						T = {}
						v4 = dedupeAndTrack(Result1.items)
						
						local function commitFirstPage()
							-- upvalues: commitItems (upval), v4 (ref), PendingFeedOverlayModule (upval), findMomentIndex (upval), p1 (upval), Signal2 (upval), FFlagMomentsFixTappedMomentIndexModule (upval), Flag (upval), PagerStoreModule (upval), Result1 (copy), FFlagMomentsStatsDeepLink (upval), RecommendationSource (upval), InitialMomentId (upval)
							commitItems(v4)
							
							if PendingFeedOverlayModule ~= nil then
								local v5 = findMomentIndex(p1.initialMomentId)
								Signal2(v5)
								
								if FFlagMomentsFixTappedMomentIndexModule and v5 ~= nil and not Flag then
									Flag = true
									PagerStoreModule.goToItem(v5)
								end
								if FFlagMomentsFixTappedMomentIndexModule then
									Flag = true
								end
								local v6 = findMomentIndex(Result1.initialMomentId)
								
								if v6 ~= nil then
									PagerStoreModule.goToItem(v6)
								end
							end
							if FFlagMomentsStatsDeepLink and Result1.initialMomentId ~= nil and p1.recommendationSource == RecommendationSource.Profile then
								for i, Value in PagerStoreModule.getItems(false) do
									if (Value.kind == "moment" or Value.kind == "avatarMoment") and Value.moment.momentId == Result1.initialMomentId then
										InitialMomentId = Result1.initialMomentId
										PagerStoreModule.goToItem(i)
										break
									end
								end
							end
						end
						
						if FFlagMomentsFixTappedMomentIndexModule then
							SignalsExperimentalModule.batch(commitFirstPage)
						else
							commitFirstPage()
						end
					else
						v4 = dedupeAndTrack(Result1.items)
						local Copy = table.clone(PagerStoreModule.getItems(false))
						local Entry = Copy[#Copy]
						
						if Entry ~= nil and Entry.kind == "skeleton" then
							table.remove(Copy)
						end
						for _, Value in v4 do
							table.insert(Copy, Value)
						end
						commitItems(Copy)
					end
					NextCursor = Result1.nextCursor
					A = if IsCountMatch or #v4 ~= 0 then 0 else A + 1
					Signal2_2(Result1.nextCursor ~= nil and A < 3)
					local Empty: string = if PagerStoreModule.getCount(false) == 0 then "Empty" else "Loaded"
					setStatus(Empty)
					if IsCountMatch then
						Analytics.reportMomentsFeedState(if Empty == "Loaded" then "loaded" else "empty", RecommendationSource1, nil)
					end
					if IsSessionGenerationMatch then
						local CurrentItem = PagerStoreModule.getCurrentItem(false)
						
						if FFlagMomentsModeratedMomentPageModule and CurrentItem ~= nil and CurrentItem.kind == "unavailableMoment" then
							MomentsSurfaceLoadManager.abort("unavailable")
						elseif Empty == "Loaded" then
							MomentsSurfaceLoadManager.primaryDataReady()
						else
							MomentsSurfaceLoadManager.abort("empty")
						end
					end
					if Result1.onAccepted ~= nil then
						Result1.onAccepted()
					end
					if p3 ~= nil or IsEndsWithCaughtUp then
						appendTerminalPage()
					end
				end
			else
				if IsCountMatch and PendingFeedOverlayModule ~= nil then
					commitItems({})
					local v5 = findMomentIndex(p1.initialMomentId)
					Signal2(v5)
					
					if FFlagMomentsFixTappedMomentIndexModule and v5 ~= nil and not Flag then
						Flag = true
						PagerStoreModule.goToItem(v5)
					end
				else
					stripTrailingSkeleton()
				end
				Flag3 = true
				p4.markLimitReached(v2.limitSeconds)
				setStatus(if PagerStoreModule.getCount(false) == 0 then "Empty" else "Loaded")
				if IsCountMatch then
					Analytics.reportMomentsFeedState("failed", RecommendationSource1, "parentalTimeLimitReached")
				else
					Analytics.reportMomentsFeedLoadMore("failed", RecommendationSource1, "parentalTimeLimitReached")
				end
				if IsSessionGenerationMatch then
					MomentsSurfaceLoadManager.abort("parentalTimeLimitReached")
				end
			end
		end)
	end
	
	local function loadInitial()
		-- upvalues: runFetch (copy)
		runFetch(true)
	end
	
	local function loadMore()
		-- upvalues: PendingFeedOverlayModule (copy), Count (ref), Signal1 (copy), p3 (copy), Signal5 (copy), Flag1 (ref), Signal4 (copy), Flag2 (ref), Signal3 (copy), FFlagMomentsParentTimeLimit (upval), Flag3 (ref), Signal2_3 (copy), Analytics (upval), RecommendationSource1 (copy), PagerStoreModule (copy), SkeletonInfo (upval), Status (ref), isTerminalPage (upval), Loading2 (copy), NextCursor (ref), p1 (copy), p2 (copy), MomentsSurfaceLoadManager (upval), p4 (copy), Parent (upval), commitItems (copy), findMomentIndex (copy), Signal2 (copy), FFlagMomentsFixTappedMomentIndexModule (upval), Flag (ref), T (ref), dedupeAndTrack (copy), FFlagMomentsStatsDeepLink (upval), RecommendationSource (upval), InitialMomentId (ref), SignalsExperimentalModule (upval), A (ref), Signal2_2 (copy), FFlagMomentsModeratedMomentPageModule (upval), IsEndsWithCaughtUp (copy), appendTerminalPage (copy), Signal2_1 (copy)
		if PendingFeedOverlayModule ~= nil and (Count == 0 or Signal1(false) ~= nil) then return end
		if p3 ~= nil and Signal5(false) then return end
		if Flag1 or Signal4(false) then return end
		if Flag2 then return end
		if not Signal3(false) then return end
		if FFlagMomentsParentTimeLimit and Flag3 then return end
		Count += 1
		local Count1: number = Count
		Flag1 = true
		Signal2_3(false)
		local Count2 = nil
		Analytics.reportMomentsFeedLoadMore("attempted", RecommendationSource1)
		PagerStoreModule.addItems({ SkeletonInfo })
		Status = "LoadingMore"
		local LoadingMore: string = Status
		
		if FFlagMomentsParentTimeLimit and Flag3 then
			LoadingMore = "LimitReached"
		elseif PendingFeedOverlayModule ~= nil then
			local Count3 = 0
			
			for _, Value in PagerStoreModule.getItems(false) do
				if Value.kind ~= "skeleton" and not isTerminalPage(Value) then
					Count3 += 1
				end
			end
			if Count3 > 0 then
				LoadingMore = if Status == "LoadingMore" then "LoadingMore" else "Loaded"
			elseif Status == "Loaded" then
				LoadingMore = "Empty"
			end
		end
		Loading2(LoadingMore)
		local NextCursor1 = NextCursor
		local Enabled = false
		task.spawn(function()
			-- upvalues: p1 (upval), NextCursor1 (copy), Flag2 (upval), Count1 (copy), Count (upval), Flag1 (upval), p2 (upval), Enabled (copy), Count2 (ref), MomentsSurfaceLoadManager (upval), FFlagMomentsParentTimeLimit (upval), p4 (upval), Parent (upval), PendingFeedOverlayModule (upval), commitItems (upval), findMomentIndex (upval), Signal2 (upval), FFlagMomentsFixTappedMomentIndexModule (upval), Flag (upval), PagerStoreModule (upval), Flag3 (upval), Status (upval), Loading2 (upval), Analytics (upval), RecommendationSource1 (upval), T (upval), dedupeAndTrack (upval), FFlagMomentsStatsDeepLink (upval), RecommendationSource (upval), InitialMomentId (upval), SignalsExperimentalModule (upval), NextCursor (upval), A (upval), Signal2_2 (upval), FFlagMomentsModeratedMomentPageModule (upval), p3 (upval), IsEndsWithCaughtUp (upval), appendTerminalPage (upval), Signal2_1 (upval), Signal2_3 (upval)
			local Success, Result = pcall(p1.fetchAsync, NextCursor1)
			
			if Flag2 or Count1 ~= Count then return end
			Flag1 = false
			local IsSessionGenerationMatch: boolean = p2 and (Enabled and (Count2 ~= nil and MomentsSurfaceLoadManager.getSessionGeneration() == Count2))
			
			if IsSessionGenerationMatch then
				MomentsSurfaceLoadManager.primaryDataResponseReceived()
			end
			local v6 = if FFlagMomentsParentTimeLimit and not Success and p4 ~= nil then require(Parent.DataHydration.MomentsParseMomentsLimitError)(Result) else nil
			
			if v6 == nil then
				local Result1 = if Success and type(Result) == "table" and type(Result.items) == "table" then Result else nil
				
				if Result1 == nil then
					if Enabled then
						if PendingFeedOverlayModule == nil then
							PagerStoreModule.reset()
						else
							commitItems({})
							local v7 = findMomentIndex(p1.initialMomentId)
							Signal2(v7)
							
							if FFlagMomentsFixTappedMomentIndexModule and v7 ~= nil and not Flag then
								Flag = true
								PagerStoreModule.goToItem(v7)
							end
						end
						Signal2_1(if Success then "Malformed feed batch" else tostring(Result))
						setStatus("Failed")
						Analytics.reportMomentsFeedState("failed", RecommendationSource1, if Success then "malformedResponse" else "requestFailed")
						
						if IsSessionGenerationMatch then
							MomentsSurfaceLoadManager.abort("failed")
							
							return
						end
					else
						stripTrailingSkeleton()
						Signal2_3(true)
						setStatus(if PagerStoreModule.getCount(false) == 0 then "Empty" else "Loaded")
						Analytics.reportMomentsFeedLoadMore("failed", RecommendationSource1, if Success then "malformedResponse" else "requestFailed")
					end
				else
					local v8 = nil
					
					if Enabled then
						T = {}
						v8 = dedupeAndTrack(Result1.items)
						
						local function commitFirstPage()
							-- upvalues: commitItems (upval), v8 (ref), PendingFeedOverlayModule (upval), findMomentIndex (upval), p1 (upval), Signal2 (upval), FFlagMomentsFixTappedMomentIndexModule (upval), Flag (upval), PagerStoreModule (upval), Result1 (copy), FFlagMomentsStatsDeepLink (upval), RecommendationSource (upval), InitialMomentId (upval)
							commitItems(v8)
							
							if PendingFeedOverlayModule ~= nil then
								local v9 = findMomentIndex(p1.initialMomentId)
								Signal2(v9)
								
								if FFlagMomentsFixTappedMomentIndexModule and v9 ~= nil and not Flag then
									Flag = true
									PagerStoreModule.goToItem(v9)
								end
								if FFlagMomentsFixTappedMomentIndexModule then
									Flag = true
								end
								local v10 = findMomentIndex(Result1.initialMomentId)
								
								if v10 ~= nil then
									PagerStoreModule.goToItem(v10)
								end
							end
							if FFlagMomentsStatsDeepLink and Result1.initialMomentId ~= nil and p1.recommendationSource == RecommendationSource.Profile then
								for i, Value in PagerStoreModule.getItems(false) do
									if (Value.kind == "moment" or Value.kind == "avatarMoment") and Value.moment.momentId == Result1.initialMomentId then
										InitialMomentId = Result1.initialMomentId
										PagerStoreModule.goToItem(i)
										break
									end
								end
							end
						end
						
						if FFlagMomentsFixTappedMomentIndexModule then
							SignalsExperimentalModule.batch(commitFirstPage)
						else
							commitFirstPage()
						end
					else
						v8 = dedupeAndTrack(Result1.items)
						local Copy = table.clone(PagerStoreModule.getItems(false))
						local Entry = Copy[#Copy]
						
						if Entry ~= nil and Entry.kind == "skeleton" then
							table.remove(Copy)
						end
						for _, Value in v8 do
							table.insert(Copy, Value)
						end
						commitItems(Copy)
					end
					NextCursor = Result1.nextCursor
					A = if Enabled or #v8 ~= 0 then 0 else A + 1
					Signal2_2(Result1.nextCursor ~= nil and A < 3)
					local Empty: string = if PagerStoreModule.getCount(false) == 0 then "Empty" else "Loaded"
					setStatus(Empty)
					if Enabled then
						Analytics.reportMomentsFeedState(if Empty == "Loaded" then "loaded" else "empty", RecommendationSource1, nil)
					end
					if IsSessionGenerationMatch then
						local CurrentItem = PagerStoreModule.getCurrentItem(false)
						
						if FFlagMomentsModeratedMomentPageModule and CurrentItem ~= nil and CurrentItem.kind == "unavailableMoment" then
							MomentsSurfaceLoadManager.abort("unavailable")
						elseif Empty == "Loaded" then
							MomentsSurfaceLoadManager.primaryDataReady()
						else
							MomentsSurfaceLoadManager.abort("empty")
						end
					end
					if Result1.onAccepted ~= nil then
						Result1.onAccepted()
					end
					if p3 ~= nil or IsEndsWithCaughtUp then
						appendTerminalPage()
					end
				end
			else
				if Enabled and PendingFeedOverlayModule ~= nil then
					commitItems({})
					local v9 = findMomentIndex(p1.initialMomentId)
					Signal2(v9)
					
					if FFlagMomentsFixTappedMomentIndexModule and v9 ~= nil and not Flag then
						Flag = true
						PagerStoreModule.goToItem(v9)
					end
				else
					stripTrailingSkeleton()
				end
				Flag3 = true
				p4.markLimitReached(v6.limitSeconds)
				setStatus(if PagerStoreModule.getCount(false) == 0 then "Empty" else "Loaded")
				if Enabled then
					Analytics.reportMomentsFeedState("failed", RecommendationSource1, "parentalTimeLimitReached")
				else
					Analytics.reportMomentsFeedLoadMore("failed", RecommendationSource1, "parentalTimeLimitReached")
				end
				if IsSessionGenerationMatch then
					MomentsSurfaceLoadManager.abort("parentalTimeLimitReached")
				end
			end
		end)
	end
	
	local function loadBeyondLimit()
		-- upvalues: Flag2 (ref), p3 (copy), Signal5 (copy), Signal3 (copy), Tbl (copy), PagerStoreModule (copy), v1 (ref), Signal2_4 (copy), appendTerminalPage (copy), SkeletonInfo (upval), FFlagMomentsParentTimeLimit (upval), Flag3 (ref), Count (ref), Flag1 (ref), Signal2_3 (copy), Analytics (upval), RecommendationSource1 (copy), Status (ref), PendingFeedOverlayModule (copy), isTerminalPage (upval), Loading2 (copy), NextCursor (ref), p1 (copy), p2 (copy), MomentsSurfaceLoadManager (upval), p4 (copy), Parent (upval), commitItems (copy), findMomentIndex (copy), Signal2 (copy), FFlagMomentsFixTappedMomentIndexModule (upval), Flag (ref), T (ref), dedupeAndTrack (copy), FFlagMomentsStatsDeepLink (upval), RecommendationSource (upval), InitialMomentId (ref), SignalsExperimentalModule (upval), A (ref), Signal2_2 (copy), FFlagMomentsModeratedMomentPageModule (upval), IsEndsWithCaughtUp (copy), Signal2_1 (copy)
		if Flag2 or p3 == nil or not Signal5(false) then return end
		if not Signal3(false) and #Tbl == 0 then return end
		local Items = PagerStoreModule.getItems(false)
		local Copy = table.clone(Items)
		local Entry = Copy[#Copy]
		local IsEndState: boolean = Entry ~= nil and Entry.kind == "endState"
		
		if IsEndState then
			table.remove(Copy)
		end
		if IsEndState then
			PagerStoreModule.goToItem(#Items)
		end
		local Count3 = 0
		
		for _, Value in Copy do
			if Value.kind ~= "skeleton" and (Value.kind ~= "endState" and Value.kind ~= "caughtUp") then
				Count3 += 1
			end
		end
		v1 = Count3 + p3
		Signal2_4(false)
		local Flag4 = false
		
		if #Tbl > 0 then
			for _, Value1 in Tbl do
				table.insert(Copy, Value1)
			end
			table.clear(Tbl)
			PagerStoreModule.setItems(Copy)
			appendTerminalPage()
			
			if Signal5(false) then return end
		else
			table.insert(Copy, SkeletonInfo)
			PagerStoreModule.setItems(Copy)
			Flag4 = true
		end
		if Flag2 then return end
		if not Signal3(false) then return end
		if FFlagMomentsParentTimeLimit and Flag3 then return end
		Count += 1
		local Count2: number = Count
		Flag1 = true
		Signal2_3(false)
		Count3 = nil
		Analytics.reportMomentsFeedLoadMore("attempted", RecommendationSource1)
		
		if not Flag4 then
			PagerStoreModule.addItems({ SkeletonInfo })
		end
		Status = "LoadingMore"
		local LoadingMore: string = Status
		
		if FFlagMomentsParentTimeLimit and Flag3 then
			LoadingMore = "LimitReached"
		elseif PendingFeedOverlayModule ~= nil then
			local Count4 = 0
			
			for _, Value2 in PagerStoreModule.getItems(false) do
				if Value2.kind ~= "skeleton" and not isTerminalPage(Value2) then
					Count4 += 1
				end
			end
			if Count4 > 0 then
				LoadingMore = if Status == "LoadingMore" then "LoadingMore" else "Loaded"
			elseif Status == "Loaded" then
				LoadingMore = "Empty"
			end
		end
		Loading2(LoadingMore)
		local NextCursor1 = NextCursor
		local Enabled = false
		task.spawn(function()
			-- upvalues: p1 (upval), NextCursor1 (copy), Flag2 (upval), Count2 (copy), Count (upval), Flag1 (upval), p2 (upval), Enabled (copy), Count3 (ref), MomentsSurfaceLoadManager (upval), FFlagMomentsParentTimeLimit (upval), p4 (upval), Parent (upval), PendingFeedOverlayModule (upval), commitItems (upval), findMomentIndex (upval), Signal2 (upval), FFlagMomentsFixTappedMomentIndexModule (upval), Flag (upval), PagerStoreModule (upval), Flag3 (upval), Status (upval), Loading2 (upval), Analytics (upval), RecommendationSource1 (upval), T (upval), dedupeAndTrack (upval), FFlagMomentsStatsDeepLink (upval), RecommendationSource (upval), InitialMomentId (upval), SignalsExperimentalModule (upval), NextCursor (upval), A (upval), Signal2_2 (upval), FFlagMomentsModeratedMomentPageModule (upval), p3 (upval), IsEndsWithCaughtUp (upval), appendTerminalPage (upval), Signal2_1 (upval), Signal2_3 (upval)
			local Success, Result = pcall(p1.fetchAsync, NextCursor1)
			
			if Flag2 or Count2 ~= Count then return end
			Flag1 = false
			local IsSessionGenerationMatch: boolean = p2 and (Enabled and (Count3 ~= nil and MomentsSurfaceLoadManager.getSessionGeneration() == Count3))
			
			if IsSessionGenerationMatch then
				MomentsSurfaceLoadManager.primaryDataResponseReceived()
			end
			local v10 = if FFlagMomentsParentTimeLimit and not Success and p4 ~= nil then require(Parent.DataHydration.MomentsParseMomentsLimitError)(Result) else nil
			
			if v10 == nil then
				local Result1 = if Success and type(Result) == "table" and type(Result.items) == "table" then Result else nil
				
				if Result1 == nil then
					if Enabled then
						if PendingFeedOverlayModule == nil then
							PagerStoreModule.reset()
						else
							commitItems({})
							local v11 = findMomentIndex(p1.initialMomentId)
							Signal2(v11)
							
							if FFlagMomentsFixTappedMomentIndexModule and v11 ~= nil and not Flag then
								Flag = true
								PagerStoreModule.goToItem(v11)
							end
						end
						Signal2_1(if Success then "Malformed feed batch" else tostring(Result))
						setStatus("Failed")
						Analytics.reportMomentsFeedState("failed", RecommendationSource1, if Success then "malformedResponse" else "requestFailed")
						
						if IsSessionGenerationMatch then
							MomentsSurfaceLoadManager.abort("failed")
							
							return
						end
					else
						stripTrailingSkeleton()
						Signal2_3(true)
						setStatus(if PagerStoreModule.getCount(false) == 0 then "Empty" else "Loaded")
						Analytics.reportMomentsFeedLoadMore("failed", RecommendationSource1, if Success then "malformedResponse" else "requestFailed")
					end
				else
					local v12 = nil
					
					if Enabled then
						T = {}
						v12 = dedupeAndTrack(Result1.items)
						
						local function commitFirstPage()
							-- upvalues: commitItems (upval), v12 (ref), PendingFeedOverlayModule (upval), findMomentIndex (upval), p1 (upval), Signal2 (upval), FFlagMomentsFixTappedMomentIndexModule (upval), Flag (upval), PagerStoreModule (upval), Result1 (copy), FFlagMomentsStatsDeepLink (upval), RecommendationSource (upval), InitialMomentId (upval)
							commitItems(v12)
							
							if PendingFeedOverlayModule ~= nil then
								local v13 = findMomentIndex(p1.initialMomentId)
								Signal2(v13)
								
								if FFlagMomentsFixTappedMomentIndexModule and v13 ~= nil and not Flag then
									Flag = true
									PagerStoreModule.goToItem(v13)
								end
								if FFlagMomentsFixTappedMomentIndexModule then
									Flag = true
								end
								local v14 = findMomentIndex(Result1.initialMomentId)
								
								if v14 ~= nil then
									PagerStoreModule.goToItem(v14)
								end
							end
							if FFlagMomentsStatsDeepLink and Result1.initialMomentId ~= nil and p1.recommendationSource == RecommendationSource.Profile then
								for i, Value in PagerStoreModule.getItems(false) do
									if (Value.kind == "moment" or Value.kind == "avatarMoment") and Value.moment.momentId == Result1.initialMomentId then
										InitialMomentId = Result1.initialMomentId
										PagerStoreModule.goToItem(i)
										break
									end
								end
							end
						end
						
						if FFlagMomentsFixTappedMomentIndexModule then
							SignalsExperimentalModule.batch(commitFirstPage)
						else
							commitFirstPage()
						end
					else
						v12 = dedupeAndTrack(Result1.items)
						local Copy = table.clone(PagerStoreModule.getItems(false))
						local Entry = Copy[#Copy]
						
						if Entry ~= nil and Entry.kind == "skeleton" then
							table.remove(Copy)
						end
						for _, Value in v12 do
							table.insert(Copy, Value)
						end
						commitItems(Copy)
					end
					NextCursor = Result1.nextCursor
					A = if Enabled or #v12 ~= 0 then 0 else A + 1
					Signal2_2(Result1.nextCursor ~= nil and A < 3)
					local Empty: string = if PagerStoreModule.getCount(false) == 0 then "Empty" else "Loaded"
					setStatus(Empty)
					if Enabled then
						Analytics.reportMomentsFeedState(if Empty == "Loaded" then "loaded" else "empty", RecommendationSource1, nil)
					end
					if IsSessionGenerationMatch then
						local CurrentItem = PagerStoreModule.getCurrentItem(false)
						
						if FFlagMomentsModeratedMomentPageModule and CurrentItem ~= nil and CurrentItem.kind == "unavailableMoment" then
							MomentsSurfaceLoadManager.abort("unavailable")
						elseif Empty == "Loaded" then
							MomentsSurfaceLoadManager.primaryDataReady()
						else
							MomentsSurfaceLoadManager.abort("empty")
						end
					end
					if Result1.onAccepted ~= nil then
						Result1.onAccepted()
					end
					if p3 ~= nil or IsEndsWithCaughtUp then
						appendTerminalPage()
					end
				end
			else
				if Enabled and PendingFeedOverlayModule ~= nil then
					commitItems({})
					local v13 = findMomentIndex(p1.initialMomentId)
					Signal2(v13)
					
					if FFlagMomentsFixTappedMomentIndexModule and v13 ~= nil and not Flag then
						Flag = true
						PagerStoreModule.goToItem(v13)
					end
				else
					stripTrailingSkeleton()
				end
				Flag3 = true
				p4.markLimitReached(v10.limitSeconds)
				setStatus(if PagerStoreModule.getCount(false) == 0 then "Empty" else "Loaded")
				if Enabled then
					Analytics.reportMomentsFeedState("failed", RecommendationSource1, "parentalTimeLimitReached")
				else
					Analytics.reportMomentsFeedLoadMore("failed", RecommendationSource1, "parentalTimeLimitReached")
				end
				if IsSessionGenerationMatch then
					MomentsSurfaceLoadManager.abort("parentalTimeLimitReached")
				end
			end
		end)
	end
	
	local function prependItem(p7)
		-- upvalues: dedupeAndTrack (copy), PagerStoreModule (copy), Loading (copy), Status (ref), FFlagMomentsParentTimeLimit (upval), Flag3 (ref), PendingFeedOverlayModule (copy), Loading2 (copy), countRealItems (copy), publishStatus (copy), setStatus (copy)
		local DedupeAndTrackResult = dedupeAndTrack({ p7 })
		
		if #DedupeAndTrackResult == 0 then return end
		PagerStoreModule.addItemAt(1, DedupeAndTrackResult[1])
		
		if Loading(false) == "Empty" then
			setStatus("Loaded")
		end
	end
	
	local function reconcileStatusAfterRemoval()
		-- upvalues: PagerStoreModule (copy), Status (ref), FFlagMomentsParentTimeLimit (upval), Flag3 (ref), PendingFeedOverlayModule (copy), Loading2 (copy), countRealItems (copy), publishStatus (copy), setStatus (copy)
		if PagerStoreModule.getCount(false) == 0 and (Status == "Loaded" or Status == "LoadingMore") then
			setStatus("Empty")
		end
	end
	
	local function retry()
		-- upvalues: PendingFeedOverlayModule (copy), Signal1 (copy), runFetch (copy), PagerStoreModule (copy)
		if PendingFeedOverlayModule == nil or Signal1(false) == nil then
			runFetch(PagerStoreModule.getCount(false) == 0)
		else
			runFetch(true)
		end
	end
	
	local function dispose()
		-- upvalues: Flag2 (ref), Callback (ref), FFlagMomentsParentTimeLimit (upval), Callback2 (ref), p1 (copy), PagerStoreModule (copy)
		Flag2 = true
		
		if Callback ~= nil then
			Callback()
		end
		if FFlagMomentsParentTimeLimit and Callback2 ~= nil then
			Callback2()
		end
		if p1.dispose then
			p1.dispose()
		end
		PagerStoreModule.dispose()
	end
	
	if FFlagMomentsParentTimeLimit and p4 ~= nil then
		local GetIsLimitReachedFunction = p4.getIsLimitReached
		Callback2 = SignalsModule.createEffect(function(p7)
			-- upvalues: GetIsLimitReachedFunction (copy), Flag3 (ref), Status (ref), FFlagMomentsParentTimeLimit (upval), PendingFeedOverlayModule (copy), PagerStoreModule (copy), Loading2 (copy), p2 (copy), SessionGeneration (ref), MomentsSurfaceLoadManager (upval), runFetch (copy), countRealItems (copy), publishStatus (copy)
			local IsLimitReached = GetIsLimitReachedFunction(p7)
			
			if IsLimitReached == Flag3 then return end
			Flag3 = IsLimitReached
			
			if IsLimitReached then
				publishStatus()
				if p2 and SessionGeneration == MomentsSurfaceLoadManager.getSessionGeneration() then
					MomentsSurfaceLoadManager.abort("parentalTimeLimitReached")
				end
			else
				runFetch(true)
			end
		end)
	end
	if PendingFeedOverlayModule ~= nil and p1.getPendingItems ~= nil then
		if p1.initialMomentId ~= nil then
			Signal2(math.huge)
		end
		local GetPendingItemsFunction = p1.getPendingItems
		Callback = SignalsModule.createEffect(function(p7)
			-- upvalues: PendingFeedOverlayModule (copy), GetPendingItemsFunction (copy), GetDeletedMomentsStoreModule (upval), PagerStoreModule (copy), Tbl (copy), SignalsExperimentalModule (upval), commitItems (copy), findMomentIndex (copy), p1 (copy), Signal2 (copy), FFlagMomentsFixTappedMomentIndexModule (upval), Flag (ref), Signal2_4 (copy), appendTerminalPage (copy), Status (ref), FFlagMomentsParentTimeLimit (upval), Flag3 (ref), PendingFeedOverlayModule (copy), Loading2 (copy), countRealItems (copy), isTerminalPage (upval)
			local UpdateResult = PendingFeedOverlayModule.update(GetPendingItemsFunction(p7), GetDeletedMomentsStoreModule(false).getDeletedIds(p7))
			local Copy = table.clone(PagerStoreModule.getItems(false))
			
			for _, Value in Tbl do
				table.insert(Copy, Value)
			end
			for i = #Copy, 1, -1 do
				local Entry = Copy[i]
				
				if isTerminalPage(Entry) then
					table.remove(Copy, i)
				end
			end
			SignalsExperimentalModule.batch(function()
				-- upvalues: commitItems (upval), Copy (copy), Tbl (upval), findMomentIndex (upval), p1 (upval), Signal2 (upval), FFlagMomentsFixTappedMomentIndexModule (upval), Flag (upval), PagerStoreModule (upval), Signal2_4 (upval), appendTerminalPage (upval), Status (upval), FFlagMomentsParentTimeLimit (upval), Flag3 (upval), PendingFeedOverlayModule (upval), Loading2 (upval), UpdateResult (copy), countRealItems (upval)
				commitItems(Copy)
				table.clear(Tbl)
				local MomentIndex = findMomentIndex(p1.initialMomentId)
				
				if MomentIndex ~= nil then
					Signal2(MomentIndex)
					
					if FFlagMomentsFixTappedMomentIndexModule and MomentIndex ~= nil and not Flag then
						Flag = true
						PagerStoreModule.goToItem(MomentIndex)
					end
				end
				Signal2_4(false)
				appendTerminalPage()
				local LoadingMore: string = Status
				
				if FFlagMomentsParentTimeLimit and Flag3 then
					LoadingMore = "LimitReached"
				elseif PendingFeedOverlayModule ~= nil then
					if countRealItems(PagerStoreModule.getItems(false)) > 0 then
						LoadingMore = if Status == "LoadingMore" then "LoadingMore" else "Loaded"
					elseif Status == "Loaded" then
						LoadingMore = "Empty"
					end
				end
				Loading2(LoadingMore)
				
				if UpdateResult and p1.recommendationSource == "Trending" then
					PagerStoreModule.goToItem(1)
				end
			end)
		end)
	end
	return {
		getInitialIndex = Signal,
		isInitialMoment = isInitialMoment,
		observabilityFeedType = RecommendationSource1,
		pager = PagerStoreModule,
		getStatus = Loading,
		getError = Signal1,
		getHasMore = Signal3,
		getLoadMoreFailed = Signal4,
		getAtScrollLimit = Signal5,
		getCanLoadMoreBeyondLimit = Signal6,
		loadInitial = loadInitial,
		loadMore = loadMore,
		loadBeyondLimit = loadBeyondLimit,
		prependItem = prependItem,
		reconcileStatusAfterRemoval = if FFlagMomentsDeferAvatarPostsHydration then reconcileStatusAfterRemoval else nil,
		refresh = loadInitial,
		retry = retry,
		dispose = dispose
	}
end