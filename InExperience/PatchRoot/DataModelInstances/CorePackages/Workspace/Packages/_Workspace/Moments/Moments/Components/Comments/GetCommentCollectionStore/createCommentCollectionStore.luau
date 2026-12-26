-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 14.1ms ]]

local HttpService = game:GetService("HttpService")
local SignalsModule = require(script:FindFirstAncestor("Moments").Parent.Signals)
local CommentCollectionTypesModule = require(script.Parent.CommentCollectionTypes)
local MergeCommentPageModule = require(script.Parent.mergeCommentPage)
local CreateCommentSessionFiltersStoreModule = require(script.Parent.Parent.GetCommentSessionFiltersStore.createCommentSessionFiltersStore)
local LoadStatus = CommentCollectionTypesModule.LoadStatus
local PendingSentinelFunction = CommentCollectionTypesModule.pendingSentinel
local CreateSignalFunction = SignalsModule.createSignal

local function specialOrderedIds(PendingSubmission, StickyPostedCommentIds)
	-- upvalues: PendingSentinelFunction (copy)
	local List = {}
	local T = {}
	local StickyPostedCommentIds1 = StickyPostedCommentIds or {}
	
	if PendingSubmission ~= nil then
		local PendingSentinelResult = PendingSentinelFunction(PendingSubmission.clientRequestId)
		table.insert(List, PendingSentinelResult)
		T[PendingSentinelResult] = true
	end
	for _, Value in StickyPostedCommentIds1 do
		if not T[Value] then
			table.insert(List, Value)
			T[Value] = true
		end
	end
	return List
end

local function defaultState(PendingSubmission, StickyPostedCommentIds)
	-- upvalues: specialOrderedIds (copy), LoadStatus (copy)
	local Tbl = StickyPostedCommentIds or {}
	
	return {
		channelId = nil,
		nextCursor = nil,
		hasMore = false,
		errorCode = nil,
		pinnedCommentId = nil,
		submissionError = nil,
		orderedCommentIds = specialOrderedIds(PendingSubmission, Tbl),
		initialLoadStatus = LoadStatus.Idle,
		loadMoreStatus = LoadStatus.Idle,
		pendingSubmission = PendingSubmission,
		stickyPostedCommentIds = table.clone(Tbl)
	}
end

return function(p1)
	-- upvalues: CreateCommentSessionFiltersStoreModule (copy), CreateSignalFunction (copy), defaultState (copy), PendingSentinelFunction (copy), MergeCommentPageModule (copy), LoadStatus (copy), specialOrderedIds (copy), HttpService (copy)
	local p2 = p1 or {}
	local CommentSessionFiltersStoreModule = if p2.sessionFilters == nil then CreateCommentSessionFiltersStoreModule() else p2.sessionFilters
	local Signal, Signal2 = CreateSignalFunction(nil)
	local Signal1, Signal2_1 = CreateSignalFunction((defaultState()))
	local Data = { get = Signal1, set = Signal2_1 }
	local v1 = nil
	local Flag = false
	
	local function requireSelectedSlot(p3) --[[ Line: 115 | Recovered 15 calls inlined by the compiler ]]
		-- upvalues: Flag (ref), Signal (copy), Data (copy)
		assert(not Flag, "Comment collection store is disposed")
		assert(Signal(false) == p3, "Comment feed must be selected before mutation")
		
		return Data
	end
	
	local function currentFilters(p3)
		-- upvalues: CommentSessionFiltersStoreModule (copy)
		if p3 == nil then
			return CommentSessionFiltersStoreModule.getFilters(false)
		else
			return p3
		end
	end
	
	local function pendingSentinelFor(p3)
		-- upvalues: PendingSentinelFunction (upval)
		local PendingSubmission = p3.pendingSubmission
		
		if PendingSubmission == nil then
			return nil
		else
			return PendingSentinelFunction(PendingSubmission.clientRequestId)
		end
	end
	
	local function applyMerge(p3, p4, Replace, p5)
		-- upvalues: Flag (ref), Signal (copy), Data (copy), MergeCommentPageModule (upval), CommentSessionFiltersStoreModule (copy), PendingSentinelFunction (upval), LoadStatus (upval), requireSelectedSlot (copy)
		local GetResult = requireSelectedSlot(p3).get(false)
		local VisibleIdsBeforeReconciliation = {}
		
		for _, OrderedCommentId in GetResult.orderedCommentIds do
			VisibleIdsBeforeReconciliation[OrderedCommentId] = true
		end
		local T = {}
		
		for _, Comment in p4.comments do
			T[Comment.commentId] = true
		end
		local StickyPostedCommentIds = {}
		local T1 = {}
		
		for _, StickyPostedCommentId in GetResult.stickyPostedCommentIds do
			if T[StickyPostedCommentId] then
				T1[StickyPostedCommentId] = true
			else
				table.insert(StickyPostedCommentIds, StickyPostedCommentId)
			end
		end
		local ExistingIds = {}
		
		for _, OrderedCommentId1 in GetResult.orderedCommentIds do
			if not T1[OrderedCommentId1] then
				table.insert(ExistingIds, OrderedCommentId1)
			end
		end
		local PendingSubmission = GetResult.pendingSubmission
		local MergeCommentPageModuleResult = MergeCommentPageModule({
			existingIds = ExistingIds,
			pageComments = p4.comments,
			filters = if p5 == nil then CommentSessionFiltersStoreModule.getFilters(false) else p5,
			replace = Replace,
			pendingSentinel = if PendingSubmission == nil then nil else PendingSentinelFunction(PendingSubmission.clientRequestId),
			stickyPostedCommentIds = StickyPostedCommentIds,
			pinnedCommentId = GetResult.pinnedCommentId,
			visibleIdsBeforeReconciliation = VisibleIdsBeforeReconciliation,
			hasMore = p4.hasMore
		})
		Data.set({
			errorCode = nil,
			orderedCommentIds = MergeCommentPageModuleResult.orderedCommentIds,
			channelId = p4.channelId or GetResult.channelId,
			nextCursor = p4.nextCursor,
			hasMore = p4.hasMore,
			initialLoadStatus = if Replace then LoadStatus.Success else GetResult.initialLoadStatus,
			loadMoreStatus = if Replace then LoadStatus.Idle else LoadStatus.Success,
			pendingSubmission = GetResult.pendingSubmission,
			stickyPostedCommentIds = StickyPostedCommentIds,
			pinnedCommentId = GetResult.pinnedCommentId,
			submissionError = GetResult.submissionError
		})
		
		return MergeCommentPageModuleResult
	end
	
	local function dropId(OrderedCommentIds, PinnedCommentId) --[[ Line: 326 | Recovered 3 calls inlined by the compiler ]]
		local List = {}
		
		for _, OrderedCommentId in OrderedCommentIds do
			if OrderedCommentId ~= PinnedCommentId then
				table.insert(List, OrderedCommentId)
			end
		end
		return List
	end
	
	local function replaceId(OrderedCommentIds, p6, CommentId)
		local List = {}
		local Flag = false
		local T = {}
		
		for _, OrderedCommentId in OrderedCommentIds do
			local CommentId1 = if OrderedCommentId == p6 then CommentId else OrderedCommentId
			
			if not T[CommentId1] then
				table.insert(List, CommentId1)
				T[CommentId1] = true
				
				if OrderedCommentId == p6 then
					Flag = true
				end
			end
		end
		if not Flag and not T[CommentId] then
			table.insert(List, 1, CommentId)
		end
		return List
	end
	
	local function moveToFront(StickyPostedCommentIds, CommentId) --[[ Line: 457 | Recovered 1 call inlined by the compiler ]]
		local List = { CommentId }
		
		for _, StickyPostedCommentId in StickyPostedCommentIds do
			if StickyPostedCommentId ~= CommentId then
				table.insert(List, StickyPostedCommentId)
			end
		end
		return List
	end
	
	return {
		getState = function(p7)
			-- upvalues: Signal (copy), defaultState (upval), Data (copy)
			return function(p8)
				-- upvalues: Signal (upval), p7 (copy), defaultState (upval), Data (upval)
				if Signal(p8) == p7 then
					return Data.get(p8)
				else
					return (defaultState())
				end
			end
		end,
		selectFeed = function(p7, p8)
			-- upvalues: Flag (ref), Signal (copy), v1 (ref), Data (copy), defaultState (upval), Signal2 (copy), CommentSessionFiltersStoreModule (copy)
			assert(not Flag, "Comment collection store is disposed")
			
			if Signal(false) ~= p7 or v1 ~= p8 then
				Data.set((defaultState()))
				v1 = p8
				Signal2(p7)
				CommentSessionFiltersStoreModule.reset()
			end
		end,
		clear = function()
			-- upvalues: Flag (ref), Data (copy), defaultState (upval), v1 (ref), Signal2 (copy), CommentSessionFiltersStoreModule (copy)
			if not Flag then
				Data.set((defaultState()))
				v1 = nil
				Signal2(nil)
				CommentSessionFiltersStoreModule.reset()
			end
		end,
		dispose = function()
			-- upvalues: Flag (ref), Data (copy), defaultState (upval), v1 (ref), Signal2 (copy), CommentSessionFiltersStoreModule (copy)
			if Flag then return end
			if not Flag then
				Data.set((defaultState()))
				v1 = nil
				Signal2(nil)
				CommentSessionFiltersStoreModule.reset()
			end
			Flag = true
		end,
		beginListSession = function(p7)
			-- upvalues: Flag (ref), Signal (copy), Data (copy), defaultState (upval), requireSelectedSlot (copy)
			local GetResult = requireSelectedSlot(p7).get(false)
			Data.set((defaultState(GetResult.pendingSubmission, GetResult.stickyPostedCommentIds)))
		end,
		resetListSession = function(p7)
			-- upvalues: Flag (ref), Signal (copy), Data (copy), specialOrderedIds (upval), LoadStatus (upval), requireSelectedSlot (copy)
			local GetResult = requireSelectedSlot(p7).get(false)
			Data.set({
				channelId = nil,
				nextCursor = nil,
				hasMore = false,
				errorCode = nil,
				orderedCommentIds = specialOrderedIds(GetResult.pendingSubmission, GetResult.stickyPostedCommentIds),
				initialLoadStatus = LoadStatus.Idle,
				loadMoreStatus = LoadStatus.Idle,
				pendingSubmission = GetResult.pendingSubmission,
				stickyPostedCommentIds = GetResult.stickyPostedCommentIds,
				pinnedCommentId = GetResult.pinnedCommentId,
				submissionError = GetResult.submissionError
			})
		end,
		beginInitialLoad = function(p7)
			-- upvalues: Flag (ref), Signal (copy), Data (copy), LoadStatus (upval), requireSelectedSlot (copy)
			local GetResult = requireSelectedSlot(p7).get(false)
			Data.set({
				errorCode = nil,
				orderedCommentIds = GetResult.orderedCommentIds,
				channelId = GetResult.channelId,
				nextCursor = GetResult.nextCursor,
				hasMore = GetResult.hasMore,
				initialLoadStatus = LoadStatus.Loading,
				loadMoreStatus = GetResult.loadMoreStatus,
				pendingSubmission = GetResult.pendingSubmission,
				stickyPostedCommentIds = GetResult.stickyPostedCommentIds,
				pinnedCommentId = GetResult.pinnedCommentId,
				submissionError = GetResult.submissionError
			})
		end,
		completeInitialLoad = function(p7, p8, p9)
			-- upvalues: applyMerge (copy)
			return (applyMerge(p7, p8, true, p9))
		end,
		beginLoadMore = function(p7)
			-- upvalues: Flag (ref), Signal (copy), Data (copy), LoadStatus (upval), requireSelectedSlot (copy)
			local GetResult = requireSelectedSlot(p7).get(false)
			Data.set({
				orderedCommentIds = GetResult.orderedCommentIds,
				channelId = GetResult.channelId,
				nextCursor = GetResult.nextCursor,
				hasMore = GetResult.hasMore,
				initialLoadStatus = GetResult.initialLoadStatus,
				loadMoreStatus = LoadStatus.Loading,
				errorCode = GetResult.errorCode,
				pendingSubmission = GetResult.pendingSubmission,
				stickyPostedCommentIds = GetResult.stickyPostedCommentIds,
				pinnedCommentId = GetResult.pinnedCommentId,
				submissionError = GetResult.submissionError
			})
		end,
		completeLoadMore = function(p7, p8, p9)
			-- upvalues: applyMerge (copy)
			return (applyMerge(p7, p8, false, p9))
		end,
		failLoad = function(p7, p8, ErrorCode)
			-- upvalues: Flag (ref), Signal (copy), Data (copy), LoadStatus (upval), requireSelectedSlot (copy)
			local GetResult = requireSelectedSlot(p7).get(false)
			Data.set({
				orderedCommentIds = GetResult.orderedCommentIds,
				channelId = GetResult.channelId,
				nextCursor = GetResult.nextCursor,
				hasMore = GetResult.hasMore,
				initialLoadStatus = if p8 == "initial" then LoadStatus.Failed else GetResult.initialLoadStatus,
				loadMoreStatus = if p8 == "more" then LoadStatus.Failed else GetResult.loadMoreStatus,
				errorCode = ErrorCode,
				pendingSubmission = GetResult.pendingSubmission,
				stickyPostedCommentIds = GetResult.stickyPostedCommentIds,
				pinnedCommentId = GetResult.pinnedCommentId,
				submissionError = GetResult.submissionError
			})
		end,
		beginPendingSubmission = function(p7, Text)
			-- upvalues: Flag (ref), Signal (copy), Data (copy), HttpService (upval), PendingSentinelFunction (upval), requireSelectedSlot (copy)
			local GetResult = requireSelectedSlot(p7).get(false)
			local PendingSubmission = GetResult.pendingSubmission
			
			if PendingSubmission == nil or PendingSubmission.text ~= Text then
				local Guid = HttpService:GenerateGUID(false)
				local PendingSentinelResult = PendingSentinelFunction(Guid)
				local List = nil
				
				if PendingSubmission == nil then
					List = table.clone(GetResult.orderedCommentIds)
				else
					local OrderedCommentIds = GetResult.orderedCommentIds
					local PendingSentinelResult1 = PendingSentinelFunction(PendingSubmission.clientRequestId)
					List = {}
					
					for _, OrderedCommentId in OrderedCommentIds do
						if OrderedCommentId ~= PendingSentinelResult1 then
							table.insert(List, OrderedCommentId)
						end
					end
				end
				table.insert(List, 1, PendingSentinelResult)
				Data.set({
					submissionError = nil,
					orderedCommentIds = List,
					channelId = GetResult.channelId,
					nextCursor = GetResult.nextCursor,
					hasMore = GetResult.hasMore,
					initialLoadStatus = GetResult.initialLoadStatus,
					loadMoreStatus = GetResult.loadMoreStatus,
					errorCode = GetResult.errorCode,
					pendingSubmission = { status = "Sending", clientRequestId = Guid, text = Text },
					stickyPostedCommentIds = GetResult.stickyPostedCommentIds,
					pinnedCommentId = GetResult.pinnedCommentId
				})
				
				return Guid
			else
				if GetResult.submissionError ~= nil then
					Data.set({
						submissionError = nil,
						orderedCommentIds = GetResult.orderedCommentIds,
						channelId = GetResult.channelId,
						nextCursor = GetResult.nextCursor,
						hasMore = GetResult.hasMore,
						initialLoadStatus = GetResult.initialLoadStatus,
						loadMoreStatus = GetResult.loadMoreStatus,
						errorCode = GetResult.errorCode,
						pendingSubmission = PendingSubmission,
						stickyPostedCommentIds = GetResult.stickyPostedCommentIds,
						pinnedCommentId = GetResult.pinnedCommentId
					})
				end
				return PendingSubmission.clientRequestId
			end
		end,
		markPendingSending = function(p8)
			-- upvalues: Flag (ref), Signal (copy), Data (copy), requireSelectedSlot (copy)
			local GetResult = requireSelectedSlot(p8).get(false)
			local PendingSubmission = GetResult.pendingSubmission
			
			if PendingSubmission ~= nil then
				Data.set({
					orderedCommentIds = GetResult.orderedCommentIds,
					channelId = GetResult.channelId,
					nextCursor = GetResult.nextCursor,
					hasMore = GetResult.hasMore,
					initialLoadStatus = GetResult.initialLoadStatus,
					loadMoreStatus = GetResult.loadMoreStatus,
					errorCode = GetResult.errorCode,
					pendingSubmission = {
						status = "Sending",
						clientRequestId = PendingSubmission.clientRequestId,
						text = PendingSubmission.text
					},
					stickyPostedCommentIds = GetResult.stickyPostedCommentIds,
					pinnedCommentId = GetResult.pinnedCommentId,
					submissionError = GetResult.submissionError
				})
			end
		end,
		markPendingOutcomeUnknown = function(p8)
			-- upvalues: Flag (ref), Signal (copy), Data (copy), requireSelectedSlot (copy)
			local GetResult = requireSelectedSlot(p8).get(false)
			local PendingSubmission = GetResult.pendingSubmission
			
			if PendingSubmission ~= nil then
				Data.set({
					orderedCommentIds = GetResult.orderedCommentIds,
					channelId = GetResult.channelId,
					nextCursor = GetResult.nextCursor,
					hasMore = GetResult.hasMore,
					initialLoadStatus = GetResult.initialLoadStatus,
					loadMoreStatus = GetResult.loadMoreStatus,
					errorCode = GetResult.errorCode,
					pendingSubmission = {
						status = "OutcomeUnknown",
						clientRequestId = PendingSubmission.clientRequestId,
						text = PendingSubmission.text
					},
					stickyPostedCommentIds = GetResult.stickyPostedCommentIds,
					pinnedCommentId = GetResult.pinnedCommentId,
					submissionError = GetResult.submissionError
				})
			end
		end,
		resolvePendingSubmission = function(p8, p9)
			-- upvalues: Flag (ref), Signal (copy), Data (copy), PendingSentinelFunction (upval), replaceId (copy), moveToFront (copy), requireSelectedSlot (copy)
			local GetResult = requireSelectedSlot(p8).get(false)
			local PendingSubmission = GetResult.pendingSubmission
			
			if PendingSubmission == nil then return end
			local SetFunction: (any) -> () = Data.set
			local Data1 = {
				pendingSubmission = nil,
				submissionError = nil,
				orderedCommentIds = replaceId(GetResult.orderedCommentIds, PendingSentinelFunction(PendingSubmission.clientRequestId), p9.commentId),
				channelId = GetResult.channelId,
				nextCursor = GetResult.nextCursor,
				hasMore = GetResult.hasMore,
				initialLoadStatus = GetResult.initialLoadStatus,
				loadMoreStatus = GetResult.loadMoreStatus,
				errorCode = GetResult.errorCode
			}
			local CommentId = p9.commentId
			Data1.stickyPostedCommentIds = moveToFront(GetResult.stickyPostedCommentIds, CommentId)
			Data1.pinnedCommentId = GetResult.pinnedCommentId
			SetFunction(Data1)
		end,
		rejectPendingSubmission = function(p8, ErrorCode)
			-- upvalues: Flag (ref), Signal (copy), Data (copy), PendingSentinelFunction (upval), dropId (copy), requireSelectedSlot (copy)
			local GetResult = requireSelectedSlot(p8).get(false)
			local PendingSubmission = GetResult.pendingSubmission
			
			if PendingSubmission == nil then return end
			local Data1 = if ErrorCode == nil then nil else { errorCode = ErrorCode, text = PendingSubmission.text }
			local SetFunction: (any) -> () = Data.set
			local Config = { pendingSubmission = nil }
			local OrderedCommentIds = GetResult.orderedCommentIds
			local PendingSentinelResult = PendingSentinelFunction(PendingSubmission.clientRequestId)
			Config.orderedCommentIds = dropId(OrderedCommentIds, PendingSentinelResult)
			Config.channelId = GetResult.channelId
			Config.nextCursor = GetResult.nextCursor
			Config.hasMore = GetResult.hasMore
			Config.initialLoadStatus = GetResult.initialLoadStatus
			Config.loadMoreStatus = GetResult.loadMoreStatus
			Config.errorCode = GetResult.errorCode
			Config.stickyPostedCommentIds = GetResult.stickyPostedCommentIds
			Config.pinnedCommentId = GetResult.pinnedCommentId
			Config.submissionError = Data1
			SetFunction(Config)
		end,
		clearSubmissionError = function(p8)
			-- upvalues: Flag (ref), Signal (copy), Data (copy), requireSelectedSlot (copy)
			local GetResult = requireSelectedSlot(p8).get(false)
			
			if GetResult.submissionError ~= nil then
				Data.set({
					submissionError = nil,
					orderedCommentIds = GetResult.orderedCommentIds,
					channelId = GetResult.channelId,
					nextCursor = GetResult.nextCursor,
					hasMore = GetResult.hasMore,
					initialLoadStatus = GetResult.initialLoadStatus,
					loadMoreStatus = GetResult.loadMoreStatus,
					errorCode = GetResult.errorCode,
					pendingSubmission = GetResult.pendingSubmission,
					stickyPostedCommentIds = GetResult.stickyPostedCommentIds,
					pinnedCommentId = GetResult.pinnedCommentId
				})
			end
		end,
		getPendingSubmission = function(p8)
			-- upvalues: Signal (copy), Data (copy)
			return if Signal(false) == p8 then Data.get(false).pendingSubmission else nil
		end,
		removeCommentId = function(p8, PinnedCommentId)
			-- upvalues: Flag (ref), Signal (copy), Data (copy), dropId (copy), requireSelectedSlot (copy)
			local GetResult = requireSelectedSlot(p8).get(false)
			local SetFunction: (any) -> () = Data.set
			local T = {}
			T.orderedCommentIds = dropId(GetResult.orderedCommentIds, PinnedCommentId)
			T.channelId = GetResult.channelId
			T.nextCursor = GetResult.nextCursor
			T.hasMore = GetResult.hasMore
			T.initialLoadStatus = GetResult.initialLoadStatus
			T.loadMoreStatus = GetResult.loadMoreStatus
			T.errorCode = GetResult.errorCode
			T.pendingSubmission = GetResult.pendingSubmission
			T.stickyPostedCommentIds = dropId(GetResult.stickyPostedCommentIds, PinnedCommentId)
			T.pinnedCommentId = if GetResult.pinnedCommentId == PinnedCommentId then nil else GetResult.pinnedCommentId
			T.submissionError = GetResult.submissionError
			SetFunction(T)
		end,
		removeCommentIdsByAuthor = function(p8, p9, Callback)
			-- upvalues: Flag (ref), Signal (copy), Data (copy), requireSelectedSlot (copy)
			local GetResult = requireSelectedSlot(p8).get(false)
			local OrderedCommentIds = {}
			
			for _, OrderedCommentId in GetResult.orderedCommentIds do
				if Callback(OrderedCommentId) ~= p9 then
					table.insert(OrderedCommentIds, OrderedCommentId)
				end
			end
			local StickyPostedCommentIds = {}
			
			for _, StickyPostedCommentId in GetResult.stickyPostedCommentIds do
				if Callback(StickyPostedCommentId) ~= p9 then
					table.insert(StickyPostedCommentIds, StickyPostedCommentId)
				end
			end
			Data.set({
				orderedCommentIds = OrderedCommentIds,
				channelId = GetResult.channelId,
				nextCursor = GetResult.nextCursor,
				hasMore = GetResult.hasMore,
				initialLoadStatus = GetResult.initialLoadStatus,
				loadMoreStatus = GetResult.loadMoreStatus,
				errorCode = GetResult.errorCode,
				pendingSubmission = GetResult.pendingSubmission,
				stickyPostedCommentIds = StickyPostedCommentIds,
				pinnedCommentId = if GetResult.pinnedCommentId == nil or Callback(GetResult.pinnedCommentId) ~= p9 then GetResult.pinnedCommentId else nil,
				submissionError = GetResult.submissionError
			})
		end,
		setPinnedComment = function(p10, PinnedCommentId)
			-- upvalues: Flag (ref), Signal (copy), Data (copy), LoadStatus (upval), PendingSentinelFunction (upval), requireSelectedSlot (copy)
			local GetResult = requireSelectedSlot(p10).get(false)
			local OrderedCommentIds = GetResult.orderedCommentIds
			
			if GetResult.initialLoadStatus == LoadStatus.Success then
				local T = {}
				local PendingSubmission = GetResult.pendingSubmission
				local PendingSentinelResult = if PendingSubmission == nil then nil else PendingSentinelFunction(PendingSubmission.clientRequestId)
				
				if PendingSentinelResult ~= nil then
					T[PendingSentinelResult] = true
				end
				for _, StickyPostedCommentId in GetResult.stickyPostedCommentIds do
					T[StickyPostedCommentId] = true
				end
				OrderedCommentIds = {}
				local Flag1 = false
				
				for _, OrderedCommentId in GetResult.orderedCommentIds do
					if not Flag1 and not T[OrderedCommentId] then
						table.insert(OrderedCommentIds, PinnedCommentId)
						Flag1 = true
					end
					if OrderedCommentId ~= PinnedCommentId then
						table.insert(OrderedCommentIds, OrderedCommentId)
					end
				end
				if not Flag1 then
					table.insert(OrderedCommentIds, PinnedCommentId)
				end
			end
			Data.set({
				orderedCommentIds = OrderedCommentIds,
				channelId = GetResult.channelId,
				nextCursor = GetResult.nextCursor,
				hasMore = GetResult.hasMore,
				initialLoadStatus = GetResult.initialLoadStatus,
				loadMoreStatus = GetResult.loadMoreStatus,
				errorCode = GetResult.errorCode,
				pendingSubmission = GetResult.pendingSubmission,
				stickyPostedCommentIds = GetResult.stickyPostedCommentIds,
				pinnedCommentId = PinnedCommentId,
				submissionError = GetResult.submissionError
			})
		end
	}
end