-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 51.2ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local _ = require(Parent.HttpClient)
local EventNames = require(Parent.MomentsCommon).Analytics.EventNames
local _ = require(Moments.Components.Comments.createCommentsAnalyticsSession)
local _ = require(Moments.Components.Comments.createCommentsRecommendationSession)
local GetCommentsFailureReasonModule = require(Moments.Analytics.getCommentsFailureReason)
local MomentsCommentsModule = require(Parent.DataHydration.MomentsComments)
local _ = require(Parent.DataHydration.MomentsStoreTypes)
local _ = require(Parent.MomentsTypes)
local SharedFlagsModule = require(Parent.SharedFlags)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local _ = require(Moments.Components.Comments.GetCommentCollectionStore.createCommentCollectionStore)
local _ = require(Moments.Components.Comments.GetCommentSessionFiltersStore.createCommentSessionFiltersStore)
local FFlagMomentsComments = SharedFlagsModule.FFlagMomentsComments
local FFlagMomentsCommentActionsRealtimeModule = require(Moments.Flags.FFlagMomentsCommentActionsRealtime)
local FFlagMomentsCommentsCountAnalyticsModule = require(Moments.Flags.FFlagMomentsCommentsCountAnalytics)
local FFlagMomentsCommentsListCountRefresh = SharedFlagsModule.FFlagMomentsCommentsListCountRefresh
local FFlagMomentsCommentDeepLinks = SharedFlagsModule.FFlagMomentsCommentDeepLinks
local FFlagMomentsCommentLevelEventsModule = require(Moments.Flags.FFlagMomentsCommentLevelEvents)
local MomentsResolveEmoteIdModule = if FFlagMomentsCommentLevelEventsModule then require(Parent.DataHydration.MomentsResolveEmoteId) else nil
local CommentCollectionTypesModule = require(Moments.Components.Comments.GetCommentCollectionStore.CommentCollectionTypes)
local _ = require(Moments.Stores.GetCommentReactionsStore.createCommentReactionsStore)
local LoadStatus = CommentCollectionTypesModule.LoadStatus
local List = { 250, 500 }
local Set = {
	AuthenticationRequired = true,
	CommentsEndpointDisabled = true,
	ViewerNotEligibleToReact = true
}
local Set1 = {
	CommentsDisabledByCreator = true,
	MomentUnavailable = true,
	ViewerNotEligibleToRead = true
}
local Set2 = {
	CommentsDisabledByCreator = true,
	MomentNotFound = true,
	MomentNotVisible = true,
	ViewerNotEligibleToRead = true,
	ViewerNotEligibleToWrite = true
}
local Config = {
	Jan = 1,
	Feb = 2,
	Mar = 3,
	Apr = 4,
	May = 5,
	Jun = 6,
	Jul = 7,
	Aug = 8,
	Sep = 9,
	Oct = 10,
	Nov = 11,
	Dec = 12
}

local function cursorKey(p1)
	return p1 or "<initial>"
end

local function defaultSchedule(p1: number, p2)
	local DelayedThread = task.delay(p1 / 1000, p2)
	
	return function()
		-- upvalues: DelayedThread (copy)
		pcall(task.cancel, DelayedThread)
	end
end

local function defaultReadStatusCode(p1, p2)
	return if p2 == nil then if p1.response == nil then p1.errorCode else p1.response.statusCode else p2
end

local function defaultReadRetryAfter(p1)
	return if p1.headers == nil then nil else p1.headers["retry-after"] or p1.headers["Retry-After"]
end

local function parseHttpDateMs(Text: string)
	-- upvalues: Config (copy)
	local Match, Match2, Match3, Match4, Match5, Match6 = string.match(Text, "^%a%a%a, (%d%d) (%a%a%a) (%d%d%d%d) (%d%d):(%d%d):(%d%d) GMT$")
	local Setting = if Match2 == nil then nil else Config[Match2]
	
	if Match == nil or Setting == nil or Match3 == nil or Match4 == nil or Match5 == nil or Match6 == nil then
		return nil
	else
		local Success, Result = pcall(DateTime.fromUniversalTime, tonumber(Match3), Setting, tonumber(Match), tonumber(Match4), tonumber(Match5), (tonumber(Match6)))
		
		return if Success then Result.UnixTimestampMillis else nil
	end
end

local function retryAfterDelayMs(p1, p2) --[[ Line: 283 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: parseHttpDateMs (copy)
	if p1 == nil then
		return 5000
	end
	local Number: number? = tonumber(p1)
	local ScaledNumber = if Number == nil then nil else Number * 1000
	
	if ScaledNumber == nil then
		local ParseHttpDateMsResult = parseHttpDateMs(p1)
		ScaledNumber = if ParseHttpDateMsResult == nil then nil else math.max(0, ParseHttpDateMsResult - p2)
	end
	return if ScaledNumber == nil or ScaledNumber < 0 or ScaledNumber > 60000 then 5000 else ScaledNumber
end

local function definitePostRejectionCode(A: number, ErrorCode) --[[ Line: 305 | Recovered 1 call inlined by the compiler ]]
	return if ErrorCode == "CommentsUnavailable" then nil elseif ErrorCode == nil then if A == nil or A == 408 or A < 400 or A >= 500 then nil elseif A == 429 then "RateLimited" elseif A == 401 then "AuthenticationRequired" else "PostRejected" else ErrorCode
end

local function selectedEmoteId(Reactions) --[[ Line: 324 | Recovered 3 calls inlined by the compiler ]]
	return if Reactions == nil or Reactions.userReaction == nil then nil else Reactions.userReaction.emoteId
end

local function isUncertainStatus(A: number): boolean --[[ Line: 328 | Recovered 1 call inlined by the compiler ]]
	return A == nil or (A == 408 or A ~= nil and (A >= 500 and A <= 599))
end

local function errorCodeFrom(p1) --[[ Line: 332 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: MomentsCommentsModule (copy)
	local ParseCommentsErrorResult = MomentsCommentsModule.parseCommentsError(p1.error)
	
	return if ParseCommentsErrorResult == nil then "CommentsUnavailable" else ParseCommentsErrorResult.errorCode
end

local function observeRequest(p1, Callback1: (any) -> ())
	-- upvalues: SignalsModule (copy)
	local Flag = false
	local Callback: () -> () = nil
	
	local function stop()
		-- upvalues: Flag (ref), Callback (ref), p1 (copy)
		if Flag then return end
		Flag = true
		
		if Callback ~= nil then
			Callback()
			Callback = nil
		end
		p1.dispose()
	end
	
	local function settle(p2)
		-- upvalues: Flag (ref), Callback (ref), p1 (copy), Callback1 (copy)
		if Flag or p2.status == "pending" then return end
		Flag = true
		
		if Callback ~= nil then
			Callback()
			Callback = nil
		end
		p1.dispose()
		Callback1(p2)
	end
	
	local StateResult = p1.state(false)
	
	if StateResult.status == "pending" then
		Callback = SignalsModule.createEffect(function(p2)
			-- upvalues: p1 (copy), Flag (ref), Callback (ref), Callback1 (copy)
			local StateResult = p1.state(p2)
			
			if not Flag then
				if StateResult.status == "pending" then return end
				Flag = true
				
				if Callback ~= nil then
					Callback()
					Callback = nil
				end
				p1.dispose()
				Callback1(StateResult)
			end
		end)
		
		if Flag and Callback ~= nil then
			Callback()
			Callback = nil
		end
		return stop
	else
		if not Flag and StateResult.status ~= "pending" then
			Flag = true
			
			if Callback ~= nil then
				Callback()
				Callback = nil
			end
			p1.dispose()
			Callback1(StateResult)
		end
		return stop
	end
end

local function rejectReactionMutation(_, _, _, _): boolean
	return false
end

local function noOp() end

return function(p1)
	-- upvalues: MomentsCommentsModule (copy), defaultSchedule (copy), defaultReadStatusCode (copy), defaultReadRetryAfter (copy), SignalsModule (copy), parseHttpDateMs (copy), LoadStatus (copy), MomentsResolveEmoteIdModule (copy), SignalsExperimentalModule (copy), Set (copy), Set2 (copy), FFlagMomentsCommentActionsRealtimeModule (copy), observeRequest (copy), FFlagMomentsCommentLevelEventsModule (copy), GetCommentsFailureReasonModule (copy), List (copy), FFlagMomentsComments (copy), EventNames (copy), FFlagMomentsCommentsCountAnalyticsModule (copy), FFlagMomentsCommentsListCountRefresh (copy), FFlagMomentsCommentDeepLinks (copy), Set1 (copy), rejectReactionMutation (copy), noOp (copy), retryAfterDelayMs (copy), isUncertainStatus (copy), selectedEmoteId (copy), errorCodeFrom (copy), definitePostRejectionCode (copy)
	local CollectionStore = p1.collectionStore
	local CommentsStore = p1.commentsStore
	local ReactionStore = p1.reactionStore
	local CatalogStore = p1.catalogStore
	local FetchPage = p1.fetchPage or MomentsCommentsModule.fetchMomentComments
	local FetchComment = p1.fetchComment or MomentsCommentsModule.fetchMomentComment
	local PostComment = p1.postComment or MomentsCommentsModule.postMomentComment
	local PutReaction = p1.putReaction or MomentsCommentsModule.putMomentCommentReaction
	local DeleteReaction = p1.deleteReaction or MomentsCommentsModule.deleteMomentCommentReaction
	local DeleteComment = p1.deleteComment or MomentsCommentsModule.deleteMomentComment
	local SessionFilters = p1.sessionFilters
	local NowMs = p1.nowMs or function()
		return DateTime.now().UnixTimestampMillis
	end
	local Schedule = p1.schedule or defaultSchedule
	local ReadStatusCode = p1.readStatusCode or defaultReadStatusCode
	local ReadRetryAfter = p1.readRetryAfter or defaultReadRetryAfter
	local ReactionDebounceMs = p1.reactionDebounceMs or 500
	local v1 = nil
	local v2 = nil
	local T = {}
	local T1 = {}
	local T2 = {}
	local FeedItemIds = {}
	local Callback: (() -> ())? = nil
	local Signal, Signal2 = SignalsModule.createSignal(0)
	local Callback1: (() -> ())? = nil
	local OwnerGeneration = CommentsStore.getOwnerGeneration(false)
	local Flag = false
	local CommentPostedCallback = nil
	local AnalyticsSession = nil
	
	local function cancelActivePage(p2) --[[ Line: 430 | Recovered 7 calls inlined by the compiler ]]
		local ActivePageRequest = p2.activePageRequest
		p2.activePageRequest = nil
		
		if ActivePageRequest ~= nil then
			ActivePageRequest.cancel()
		end
		local ActivePinnedRequest = p2.activePinnedRequest
		p2.activePinnedRequest = nil
		
		if ActivePinnedRequest ~= nil then
			p2.hasRequestedPinnedComment = false
			ActivePinnedRequest.cancel()
		end
	end
	
	local function getSession(FeedItemId, SessionId) --[[ Line: 445 | Recovered 8 calls inlined by the compiler ]]
		-- upvalues: v1 (ref), Flag (ref), CommentsStore (copy)
		local v3 = v1
		
		return if Flag or v3 == nil or v3.feedItemId ~= FeedItemId or v3.sessionId ~= SessionId or v3.ownerGeneration ~= CommentsStore.getOwnerGeneration(false) or v3.refCount == 0 then nil else v3
	end
	
	local function isCurrentRequestSession(p2, FeedItemId, SessionId, OwnerGeneration): boolean
		-- upvalues: Flag (ref), v1 (ref), CommentsStore (copy)
		return not Flag and (v1 == p2 and (p2.feedItemId == FeedItemId and (p2.sessionId == SessionId and p2.ownerGeneration == OwnerGeneration)) and CommentsStore.getOwnerGeneration(false) == OwnerGeneration)
	end
	
	local function cancelIntentExpiry(CommentId) --[[ Line: 474 | Recovered 16 calls inlined by the compiler ]]
		-- upvalues: T2 (copy)
		local Entry: () -> () = T2[CommentId]
		T2[CommentId] = nil
		
		if Entry ~= nil then
			Entry()
		end
	end
	
	local function scheduleIntentExpiry(CommentId, Generation) --[[ Line: 482 | Recovered 7 calls inlined by the compiler ]]
		-- upvalues: T2 (copy), Schedule (copy), ReactionStore (copy), FeedItemIds (copy), cancelIntentExpiry (copy)
		cancelIntentExpiry(CommentId)
		T2[CommentId] = Schedule(10000, function()
			-- upvalues: T2 (upval), CommentId (copy), ReactionStore (upval), Generation (copy), FeedItemIds (upval)
			T2[CommentId] = nil
			
			if ReactionStore.expireIntent(CommentId, Generation) then
				FeedItemIds[CommentId] = nil
			end
		end)
	end
	
	local function cancelReactionRequest(CommentId)
		-- upvalues: T (copy)
		local Entry = T[CommentId]
		T[CommentId] = nil
		
		if Entry == nil then return end
		if Entry.cancelRequest ~= nil then
			Entry.cancelRequest()
			Entry.cancelRequest = nil
		end
		if Entry.cancelRetry ~= nil then
			Entry.cancelRetry()
			Entry.cancelRetry = nil
		end
		if Entry.cancelDebounce ~= nil then
			Entry.cancelDebounce()
			Entry.cancelDebounce = nil
		end
	end
	
	local function hardResetReaction(p2, Key, p3, p4)
		-- upvalues: cancelReactionRequest (copy), T2 (copy), FeedItemIds (copy), ReactionStore (copy), cancelIntentExpiry (copy)
		cancelReactionRequest(Key)
		cancelIntentExpiry(Key)
		FeedItemIds[Key] = nil
		ReactionStore.clearComment(Key)
		
		if p3 ~= nil then
			ReactionStore.setCommentRestriction(p2, Key, p3, p4)
		end
	end
	
	local function clearReactionState()
		-- upvalues: T (copy), cancelReactionRequest (copy), T2 (copy), Callback (ref), FeedItemIds (copy), ReactionStore (copy)
		local List = {}
		
		for i in T do
			table.insert(List, i)
		end
		for _, Value in List do
			cancelReactionRequest(Value)
		end
		local List1 = {}
		
		for i1 in T2 do
			table.insert(List1, i1)
		end
		for _, Value1 in List1 do
			local Entry: () -> () = T2[Value1]
			T2[Value1] = nil
			
			if Entry ~= nil then
				Entry()
			end
		end
		if Callback ~= nil then
			Callback()
			Callback = nil
		end
		table.clear(FeedItemIds)
		ReactionStore.clear()
	end
	
	local function clearReactionsForFeed(FeedItemId, p2)
		-- upvalues: FeedItemIds (copy), cancelReactionRequest (copy), T2 (copy), ReactionStore (copy), cancelIntentExpiry (copy)
		local List = {}
		
		for i, FeedItemId1 in FeedItemIds do
			if FeedItemId1 == FeedItemId then
				table.insert(List, i)
			end
		end
		for _, Value in List do
			cancelReactionRequest(Value)
			cancelIntentExpiry(Value)
			FeedItemIds[Value] = nil
		end
		ReactionStore.clearFeed(FeedItemId)
		ReactionStore.setFeedRestriction(FeedItemId, p2)
	end
	
	local function setReactionCooldown(p3)
		-- upvalues: NowMs (copy), ReactionStore (copy), parseHttpDateMs (upval), Callback (ref), Schedule (copy), retryAfterDelayMs (upval)
		local NowMsResult: number = NowMs()
		local CooldownUntilMs: number = ReactionStore.getCooldownUntilMs(false)
		local RetryAfterDelayMsResult = retryAfterDelayMs(p3, NowMsResult)
		local Largest = math.max(CooldownUntilMs, NowMsResult + RetryAfterDelayMsResult)
		ReactionStore.setCooldownUntilMs(Largest)
		
		if Callback ~= nil then
			Callback()
		end
		Callback = Schedule(math.max(0, Largest - NowMsResult), function()
			-- upvalues: Callback (upval), ReactionStore (upval), Largest (copy)
			Callback = nil
			
			if ReactionStore.getCooldownUntilMs(false) == Largest then
				ReactionStore.setCooldownUntilMs(0)
			end
		end)
	end
	
	local function clearPostCooldown() --[[ Line: 579 | Recovered 5 calls inlined by the compiler ]]
		-- upvalues: Callback1 (ref), Signal2 (copy)
		if Callback1 ~= nil then
			Callback1()
			Callback1 = nil
		end
		Signal2(0)
	end
	
	local function setPostCooldown(p3)
		-- upvalues: NowMs (copy), Signal (copy), parseHttpDateMs (upval), Signal2 (copy), Callback1 (ref), Schedule (copy), retryAfterDelayMs (upval)
		local NowMsResult: number = NowMs()
		local SignalResult: number = Signal(false)
		local RetryAfterDelayMsResult = retryAfterDelayMs(p3, NowMsResult)
		local Largest = math.max(SignalResult, NowMsResult + RetryAfterDelayMsResult)
		Signal2(Largest)
		
		if Callback1 ~= nil then
			Callback1()
		end
		Callback1 = Schedule(math.max(0, Largest - NowMsResult), function()
			-- upvalues: Callback1 (upval), Signal (upval), Largest (copy), Signal2 (upval)
			Callback1 = nil
			
			if Signal(false) == Largest then
				Signal2(0)
			end
		end)
	end
	
	local function isPostCoolingDown(): boolean --[[ Line: 603 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Signal (copy), NowMs (copy), Callback1 (ref), Signal2 (copy), clearPostCooldown (copy)
		local SignalResult = Signal(false)
		
		if SignalResult == 0 then
			return false
		end
		if NowMs() < SignalResult then
			return true
		end
		clearPostCooldown()
		return false
	end
	
	local function markFeedUnavailable(FeedItemId, p3)
		-- upvalues: v1 (ref), CommentsStore (copy), CollectionStore (copy), LoadStatus (upval), cancelActivePage (copy)
		local v3 = v1
		
		if v3 == nil or v3.feedItemId ~= FeedItemId or v3.ownerGeneration ~= CommentsStore.getOwnerGeneration(false) then return end
		cancelActivePage(v3)
		local More: string = if CollectionStore.getState(FeedItemId)(false).initialLoadStatus == LoadStatus.Success then "more" else "initial"
		CollectionStore.failLoad(FeedItemId, More, p3)
	end
	
	local function getOpenAnalyticsSession(FeedItemId)
		-- upvalues: v1 (ref), p1 (copy)
		local v3 = v1
		
		if p1.getAnalyticsSession == nil or v3 == nil or v3.feedItemId ~= FeedItemId then
			return nil
		else
			return p1.getAnalyticsSession(FeedItemId, v3.sessionId)
		end
	end
	
	local function getOpenCommentActionLogger(FeedItemId)
		-- upvalues: v1 (ref), p1 (copy)
		local v3 = v1
		
		if p1.getCommentActionLogger == nil or v3 == nil or v3.feedItemId ~= FeedItemId then
			return nil
		else
			return p1.getCommentActionLogger(FeedItemId, v3.sessionId)
		end
	end
	
	local function logConfirmedReaction(p3, Verb, Callback: (any, any, any, any) -> ())
		-- upvalues: CatalogStore (copy), MomentsResolveEmoteIdModule (upval), CommentsStore (copy)
		if Callback == nil then return end
		local ReactionTypeForEmoteIdResult = nil
		local GetCachedEmojiCatalog = if CatalogStore == nil then nil else CatalogStore.getCachedEmojiCatalog
		
		if GetCachedEmojiCatalog ~= nil then
			local CachedEmojiCatalog = GetCachedEmojiCatalog(false)
			
			if CachedEmojiCatalog.source == "cache" and CachedEmojiCatalog.status == "Ready" then
				ReactionTypeForEmoteIdResult = MomentsResolveEmoteIdModule.reactionTypeForEmoteId(CachedEmojiCatalog.emojis, p3.emoteId)
			end
		end
		local DataResult = CommentsStore.getCachedComment(p3.commentId).data(false)
		Callback(p3.commentId, if Verb == "PUT" then "REACTION_ADD" else "REACTION_REMOVE", ReactionTypeForEmoteIdResult, DataResult ~= nil and DataResult.isAuthoredByViewer)
	end
	
	local function logReactionRequest(p3, Verb, Status, FailureReason) --[[ Line: 672 | Recovered 1 call inlined by the compiler ]]
		local AnalyticsSession = p3.analyticsSession
		
		if AnalyticsSession == nil then return end
		local Data = {
			status = Status,
			action = if Verb == "PUT" then "add" else "remove"
		}
		
		if FailureReason ~= nil then
			Data.failureReason = FailureReason
		end
		AnalyticsSession.logRealtimeEvent("MomentsCommentReaction", Data)
	end
	
	local function commitProjectedReaction(p3)
		-- upvalues: ReactionStore (copy), CommentsStore (copy), SignalsExperimentalModule (upval)
		local Intent = ReactionStore.getIntent(p3.commentId, false)
		
		if Intent == nil or Intent.generation ~= p3.generation then
			return false
		end
		local DataResult = CommentsStore.getCachedComment(p3.commentId).data(false)
		
		if DataResult == nil then
			return ReactionStore.markLocallyConfirmed(p3.commentId, p3.generation)
		end
		local Reactions = ReactionStore.getProjection(p3.feedItemId, p3.commentId, DataResult.reactions, false).reactions
		
		if Reactions == nil then
			return ReactionStore.markLocallyConfirmed(p3.commentId, p3.generation)
		else
			local Copy = table.clone(DataResult)
			Copy.reactions = Reactions
			local ConfirmAndRebaseResult = false
			SignalsExperimentalModule.batch(function()
				-- upvalues: CommentsStore (upval), Copy (copy), p3 (copy), ConfirmAndRebaseResult (ref), ReactionStore (upval), Reactions (copy)
				CommentsStore.upsertComments({ Copy }, p3.ownerGeneration)
				ConfirmAndRebaseResult = ReactionStore.confirmAndRebase(p3.commentId, p3.generation, Reactions)
			end)
			
			return ConfirmAndRebaseResult
		end
	end
	
	local function retainUncertainUntilExpiry(p3)
		-- upvalues: T (copy), ReactionStore (copy), T2 (copy), Schedule (copy), FeedItemIds (copy), cancelIntentExpiry (copy), scheduleIntentExpiry (copy)
		T[p3.commentId] = nil
		p3.cancelRetry = nil
		ReactionStore.markUncertain(p3.commentId, p3.generation)
		local CommentId = p3.commentId
		local Generation = p3.generation
		scheduleIntentExpiry(CommentId, Generation)
	end
	
	local function rollbackReaction(p3, p4)
		-- upvalues: T2 (copy), ReactionStore (copy), FeedItemIds (copy), Schedule (copy), cancelIntentExpiry (copy), scheduleIntentExpiry (copy)
		local CommentId = p3.commentId
		cancelIntentExpiry(CommentId)
		if not ReactionStore.rollback(p3.commentId, p3.generation, p4) then return end
		local Intent = ReactionStore.getIntent(p3.commentId, false)
		
		if Intent == nil or Intent.status ~= "LocallyConfirmed" then
			FeedItemIds[p3.commentId] = nil
			
			return
		end
		FeedItemIds[p3.commentId] = p3.feedItemId
		local CommentId1 = p3.commentId
		local Generation = Intent.generation
		scheduleIntentExpiry(CommentId1, Generation)
	end
	
	local function applyTerminalFailure(p3, p4, CommentsUnavailable)
		-- upvalues: clearReactionsForFeed (copy), markFeedUnavailable (copy), Set (upval), clearReactionState (copy), ReactionStore (copy), Set2 (upval), cancelReactionRequest (copy), T2 (copy), FeedItemIds (copy), rollbackReaction (copy), cancelIntentExpiry (copy)
		if CommentsUnavailable == "MomentUnavailable" then
			clearReactionsForFeed(p3.feedItemId, CommentsUnavailable)
			markFeedUnavailable(p3.feedItemId, CommentsUnavailable)
			
			return
		end
		if Set[CommentsUnavailable] then
			clearReactionState()
			ReactionStore.setGlobalRestriction(CommentsUnavailable)
			
			return
		end
		if Set2[CommentsUnavailable] then
			clearReactionsForFeed(p3.feedItemId, CommentsUnavailable)
			
			return
		end
		if CommentsUnavailable == "CommentNotFound" or p4 == 404 then
			local FeedItemId = p3.feedItemId
			local CommentId = p3.commentId
			local Generation = p3.generation
			cancelReactionRequest(CommentId)
			cancelIntentExpiry(CommentId)
			FeedItemIds[CommentId] = nil
			ReactionStore.clearComment(CommentId)
			
			if CommentsUnavailable ~= nil then
				ReactionStore.setCommentRestriction(FeedItemId, CommentId, CommentsUnavailable, Generation)
			end
		else
			rollbackReaction(p3, CommentsUnavailable)
		end
	end
	
	local _ = nil
	
	local function v113(p3)
		-- upvalues: Flag (ref), T (copy), CommentsStore (copy), ReactionStore (copy), rollbackReaction (copy), NowMs (copy), Schedule (copy), v113 (ref), T2 (copy), FeedItemIds (copy), ReadRetryAfter (copy), PutReaction (copy), DeleteReaction (copy), p1 (copy), FFlagMomentsCommentActionsRealtimeModule (upval), observeRequest (upval), FFlagMomentsCommentLevelEventsModule (upval), logConfirmedReaction (copy), commitProjectedReaction (copy), ReadStatusCode (copy), MomentsCommentsModule (upval), GetCommentsFailureReasonModule (upval), setReactionCooldown (copy), List (upval), applyTerminalFailure (copy), cancelIntentExpiry (copy), scheduleIntentExpiry (copy), logReactionRequest (copy), isUncertainStatus (upval)
		if Flag or T[p3.commentId] ~= p3 or CommentsStore.getOwnerGeneration(false) ~= p3.ownerGeneration or ReactionStore.getIntent(p3.commentId, false) == nil then return end
		if not p3.syncIsUncertain and p3.desiredEmoteId == p3.syncedEmoteId then
			T[p3.commentId] = nil
			rollbackReaction(p3, nil)
			
			return
		end
		local NowMsResult: number = NowMs()
		local CooldownUntilMs: number = ReactionStore.getCooldownUntilMs(false)
		
		if NowMsResult < CooldownUntilMs then
			ReactionStore.markUncertain(p3.commentId, p3.generation)
			local CooldownUntilMsDelta = CooldownUntilMs - NowMsResult
			
			if NowMsResult - p3.startedAtMs + CooldownUntilMsDelta <= 2000 then
				p3.cancelRetry = Schedule(CooldownUntilMsDelta, function()
					-- upvalues: p3 (copy), v113 (upval)
					p3.cancelRetry = nil
					v113(p3)
				end)
				
				return
			end
			T[p3.commentId] = nil
			p3.cancelRetry = nil
			ReactionStore.markUncertain(p3.commentId, p3.generation)
			local CommentId = p3.commentId
			local Generation = p3.generation
			scheduleIntentExpiry(CommentId, Generation)
		else
			if CooldownUntilMs > 0 then
				ReactionStore.setCooldownUntilMs(0)
			end
			if p3.attemptGeneration ~= p3.generation then
				p3.attemptGeneration = p3.generation
				p3.attempt = 0
				p3.startedAtMs = NowMsResult
			end
			if p3.attempt > 0 and NowMsResult - p3.startedAtMs > 2000 then
				T[p3.commentId] = nil
				p3.cancelRetry = nil
				ReactionStore.markUncertain(p3.commentId, p3.generation)
				local CommentId = p3.commentId
				local Generation = p3.generation
				scheduleIntentExpiry(CommentId, Generation)
			else
				p3.attempt += 1
				
				if not ReactionStore.markPending(p3.commentId, p3.generation) then
					T[p3.commentId] = nil
					
					return
				end
				p3.readyToCommit = false
				local Generation = p3.generation
				local DesiredEmoteId = p3.desiredEmoteId
				local Verb = p3.verb
				local LogCommentAction = p3.logCommentAction
				local StatusCode = nil
				local v3 = nil
				local v4 = (if Verb == "PUT" then PutReaction else DeleteReaction)(p3.feedItemId, p3.commentId, p3.emoteId, p1.network, {
					[429] = {
						function(p4)
							-- upvalues: StatusCode (ref), v3 (ref), ReadRetryAfter (upval)
							StatusCode = p4.statusCode
							v3 = ReadRetryAfter(p4)
						end
					}
				})
				
				if FFlagMomentsCommentActionsRealtimeModule then
					local AnalyticsSession = p3.analyticsSession
					
					if AnalyticsSession ~= nil then
						AnalyticsSession.logRealtimeEvent("MomentsCommentReaction", {
							status = "attempted",
							action = if Verb == "PUT" then "add" else "remove"
						})
					end
				end
				p3.cancelRequest = observeRequest(v4, function(p4)
					-- upvalues: Flag (upval), T (upval), p3 (copy), CommentsStore (upval), FFlagMomentsCommentActionsRealtimeModule (upval), Verb (copy), FFlagMomentsCommentLevelEventsModule (upval), logConfirmedReaction (upval), LogCommentAction (copy), DesiredEmoteId (copy), Generation (copy), commitProjectedReaction (upval), T2 (upval), Schedule (upval), ReactionStore (upval), FeedItemIds (upval), v113 (upval), ReadStatusCode (upval), StatusCode (ref), MomentsCommentsModule (upval), GetCommentsFailureReasonModule (upval), rollbackReaction (upval), setReactionCooldown (upval), v3 (ref), List (upval), NowMs (upval), applyTerminalFailure (upval), cancelIntentExpiry (upval), logReactionRequest (upval), scheduleIntentExpiry (upval), isUncertainStatus (upval)
					if Flag or T[p3.commentId] ~= p3 or CommentsStore.getOwnerGeneration(false) ~= p3.ownerGeneration then return end
					p3.cancelRequest = nil
					
					if FFlagMomentsCommentActionsRealtimeModule and p4.status == "succeeded" then
						local AnalyticsSession = p3.analyticsSession
						
						if AnalyticsSession ~= nil then
							AnalyticsSession.logRealtimeEvent("MomentsCommentReaction", {
								status = "succeeded",
								action = if Verb == "PUT" then "add" else "remove"
							})
						end
					end
					if FFlagMomentsCommentLevelEventsModule and p4.status == "succeeded" then
						logConfirmedReaction(p3, Verb, LogCommentAction)
					end
					if p4.status == "succeeded" then
						p3.syncedEmoteId = DesiredEmoteId
						p3.syncIsUncertain = false
						
						if p3.generation == Generation then
							T[p3.commentId] = nil
							
							if commitProjectedReaction(p3) then
								local CommentId = p3.commentId
								scheduleIntentExpiry(CommentId, Generation)
							end
						else
							if p3.desiredEmoteId == p3.syncedEmoteId then
								T[p3.commentId] = nil
								
								if commitProjectedReaction(p3) then
									local CommentId = p3.commentId
									local Generation1 = p3.generation
									scheduleIntentExpiry(CommentId, Generation1)
									return
								end
							elseif p3.readyToCommit then
								v113(p3)
							end
						end
					else
						local StatusCode1: number = ReadStatusCode(p4, StatusCode)
						local ParseCommentsErrorResult = MomentsCommentsModule.parseCommentsError(p4.error)
						local CommentsUnavailable = if ParseCommentsErrorResult == nil then "CommentsUnavailable" else ParseCommentsErrorResult.errorCode
						
						if FFlagMomentsCommentActionsRealtimeModule then
							local CommentsFailureReasonModule = GetCommentsFailureReasonModule(CommentsUnavailable, StatusCode1)
							logReactionRequest(p3, Verb, "failed", CommentsFailureReasonModule)
						end
						if StatusCode1 == 429 then
							T[p3.commentId] = nil
							rollbackReaction(p3, nil)
							setReactionCooldown(v3)
							
							return
						end
						if not isUncertainStatus(StatusCode1) then
							T[p3.commentId] = nil
							applyTerminalFailure(p3, StatusCode1, CommentsUnavailable)
							
							return
						end
						p3.syncIsUncertain = true
						
						if p3.generation == Generation then
							ReactionStore.markUncertain(p3.commentId, Generation)
							local Item = List[p3.attempt]
							
							if p3.attempt <= 2 and (Item ~= nil and NowMs() - p3.startedAtMs + Item <= 2000) then
								p3.cancelRetry = Schedule(Item, function()
									-- upvalues: p3 (upval), T (upval), CommentsStore (upval), v113 (upval)
									p3.cancelRetry = nil
									
									if T[p3.commentId] == p3 and CommentsStore.getOwnerGeneration(false) == p3.ownerGeneration then
										v113(p3)
									end
								end)
								
								return
							end
							T[p3.commentId] = nil
							p3.cancelRetry = nil
							ReactionStore.markUncertain(p3.commentId, p3.generation)
							local CommentId = p3.commentId
							local Generation2 = p3.generation
							scheduleIntentExpiry(CommentId, Generation2)
						elseif p3.readyToCommit then
							v113(p3)
						end
					end
				end)
			end
		end
	end
	
	local function scheduleReactionCommit(p3)
		-- upvalues: ReactionDebounceMs (copy), v113 (ref), Schedule (copy), Flag (ref), T (copy)
		if p3.cancelDebounce ~= nil then
			p3.cancelDebounce()
			p3.cancelDebounce = nil
		end
		p3.readyToCommit = false
		
		if ReactionDebounceMs <= 0 then
			p3.readyToCommit = true
			
			if p3.cancelRequest == nil and p3.cancelRetry == nil then
				v113(p3)
			end
		else
			p3.cancelDebounce = Schedule(ReactionDebounceMs, function()
				-- upvalues: p3 (copy), Flag (upval), T (upval), v113 (upval)
				p3.cancelDebounce = nil
				
				if Flag or T[p3.commentId] ~= p3 then return end
				p3.readyToCommit = true
				
				if p3.cancelRequest == nil and p3.cancelRetry == nil then
					v113(p3)
				end
			end)
		end
	end
	
	local function beginReactionMutation(FeedItemId, CommentId, EmoteId, p3, DesiredEmoteId, Verb, SyncedEmoteId): boolean
		-- upvalues: Flag (ref), ReactionStore (copy), NowMs (copy), T2 (copy), T (copy), CommentsStore (copy), FFlagMomentsCommentActionsRealtimeModule (upval), v1 (ref), p1 (copy), FFlagMomentsCommentLevelEventsModule (upval), FeedItemIds (copy), scheduleReactionCommit (copy), cancelIntentExpiry (copy)
		if Flag or ReactionStore.getRestriction(FeedItemId, CommentId, false) ~= nil then
			return false
		end
		local NowMsResult = NowMs()
		local CooldownUntilMs: number = ReactionStore.getCooldownUntilMs(false)
		
		if NowMsResult < CooldownUntilMs then
			return false
		end
		if CooldownUntilMs > 0 then
			ReactionStore.setCooldownUntilMs(0)
		end
		cancelIntentExpiry(CommentId)
		local BeginIntentResult = ReactionStore.beginIntent(FeedItemId, CommentId, p3, DesiredEmoteId)
		local Entry = T[CommentId]
		
		if Entry == nil then
			Entry = {
				attempt = 0,
				syncIsUncertain = false,
				readyToCommit = false,
				cancelRequest = nil,
				cancelRetry = nil,
				cancelDebounce = nil,
				feedItemId = FeedItemId,
				commentId = CommentId,
				emoteId = EmoteId,
				verb = Verb,
				generation = BeginIntentResult,
				ownerGeneration = CommentsStore.getOwnerGeneration(false),
				startedAtMs = NowMsResult,
				attemptGeneration = BeginIntentResult,
				desiredEmoteId = DesiredEmoteId,
				syncedEmoteId = SyncedEmoteId
			}
			T[CommentId] = Entry
		else
			Entry.verb = Verb
			Entry.generation = BeginIntentResult
			Entry.desiredEmoteId = DesiredEmoteId
			
			if Entry.cancelRetry ~= nil then
				Entry.cancelRetry()
				Entry.cancelRetry = nil
				Entry.syncIsUncertain = true
			end
		end
		if FFlagMomentsCommentActionsRealtimeModule then
			local v3 = v1
			Entry.analyticsSession = if p1.getAnalyticsSession == nil or v3 == nil or v3.feedItemId ~= FeedItemId then nil else p1.getAnalyticsSession(FeedItemId, v3.sessionId)
		end
		if FFlagMomentsCommentLevelEventsModule then
			local v4 = v1
			Entry.logCommentAction = if p1.getCommentActionLogger == nil or v4 == nil or v4.feedItemId ~= FeedItemId then nil else p1.getCommentActionLogger(FeedItemId, v4.sessionId)
		end
		FeedItemIds[CommentId] = FeedItemId
		scheduleReactionCommit(Entry)
		
		return true
	end
	
	local function ensureReactionPresent(FeedItemId, CommentId, DesiredEmoteId, p3)
		-- upvalues: ReactionStore (copy), beginReactionMutation (copy), selectedEmoteId (upval)
		if p3 == nil then
			return false
		else
			local Reactions = ReactionStore.getProjection(FeedItemId, CommentId, p3, false).reactions
			
			return Reactions ~= nil and selectedEmoteId(Reactions) == nil and beginReactionMutation(FeedItemId, CommentId, DesiredEmoteId, p3, DesiredEmoteId, "PUT", nil)
		end
	end
	
	local function ensureReactionAbsent(FeedItemId, CommentId, EmoteId, p3)
		-- upvalues: ReactionStore (copy), beginReactionMutation (copy), selectedEmoteId (upval)
		if p3 == nil then
			return false
		else
			local Reactions = ReactionStore.getProjection(FeedItemId, CommentId, p3, false).reactions
			
			return Reactions ~= nil and selectedEmoteId(Reactions) == EmoteId and beginReactionMutation(FeedItemId, CommentId, EmoteId, p3, nil, "DELETE", EmoteId)
		end
	end
	
	local Callback2 = nil
	
	local function failInvalidContinuation(FeedItemId)
		-- upvalues: CollectionStore (copy)
		local v3 = CollectionStore.getState(FeedItemId)(false)
		
		if #v3.orderedCommentIds > 0 or v3.pendingSubmission ~= nil then
			CollectionStore.failLoad(FeedItemId, "more", "CommentsUnavailable")
		else
			CollectionStore.failLoad(FeedItemId, "initial", "CommentsUnavailable")
		end
	end
	
	local function continueAfterMerge(FeedItemId, SessionId, p3, ShouldContinuePaging)
		-- upvalues: v1 (ref), Flag (ref), CommentsStore (copy), failInvalidContinuation (copy), Callback2 (ref), getSession (copy)
		if not p3.hasMore then return end
		local Session = getSession(FeedItemId, SessionId)
		
		if Session == nil then return end
		local NextCursor = p3.nextCursor
		
		if NextCursor == nil or Session.requestedCursors[NextCursor or "<initial>"] == true then
			failInvalidContinuation(FeedItemId)
			
			return
		end
		if ShouldContinuePaging then
			Callback2(FeedItemId, SessionId, "more", NextCursor)
		end
	end
	
	local function commentsForUpsert(Comments, Generation)
		-- upvalues: ReactionStore (copy), CommentsStore (copy), selectedEmoteId (upval)
		local Buffer = table.create(#Comments)
		
		for _, Comment in Comments do
			local v3 = Comment
			local Intent = ReactionStore.getIntent(Comment.commentId, false)
			local IsDesiredEmoteIdMatch = false
			
			if Comment.reactions ~= nil then
				IsDesiredEmoteIdMatch = false
				
				if Intent ~= nil then
					local Reactions = Comment.reactions
					IsDesiredEmoteIdMatch = selectedEmoteId(Reactions) == Intent.desiredEmoteId
				end
			end
			if Intent ~= nil and Generation < Intent.generation and not IsDesiredEmoteIdMatch then
				local DataResult = CommentsStore.getCachedComment(Comment.commentId).data(false)
				
				if DataResult ~= nil then
					v3 = table.clone(Comment)
					v3.reactions = DataResult.reactions
				end
			end
			table.insert(Buffer, v3)
		end
		return Buffer
	end
	
	local function requestPinnedComment(p3, FeedItemId, SessionId)
		-- upvalues: p1 (copy), CommentsStore (copy), ReactionStore (copy), FetchComment (copy), observeRequest (upval), Flag (ref), v1 (ref), SessionFilters (copy), commentsForUpsert (copy), cancelReactionRequest (copy), T2 (copy), FeedItemIds (copy), CollectionStore (copy), cancelIntentExpiry (copy)
		if p3.hasRequestedPinnedComment or p1.getPinnedCommentId == nil then return end
		p3.hasRequestedPinnedComment = true
		local PinnedCommentId = p1.getPinnedCommentId(FeedItemId, SessionId)
		
		if PinnedCommentId ~= nil and PinnedCommentId ~= "" then
			local OwnerGeneration = CommentsStore.getOwnerGeneration(false)
			local Generation = ReactionStore.getGeneration(false)
			local Comment = FetchComment(FeedItemId, PinnedCommentId, p1.network)
			local Methods = { cancel = function() end }
			p3.activePinnedRequest = Methods
			Methods.cancel = observeRequest(Comment, function(p4)
				-- upvalues: p3 (copy), FeedItemId (copy), SessionId (copy), OwnerGeneration (copy), Flag (upval), v1 (upval), CommentsStore (upval), Methods (copy), PinnedCommentId (copy), SessionFilters (upval), commentsForUpsert (upval), Generation (copy), ReactionStore (upval), cancelReactionRequest (upval), T2 (upval), FeedItemIds (upval), CollectionStore (upval), cancelIntentExpiry (upval)
				if Flag or (v1 ~= p3 or (p3.feedItemId ~= FeedItemId or (p3.sessionId ~= SessionId or (p3.ownerGeneration ~= OwnerGeneration or CommentsStore.getOwnerGeneration(false) ~= OwnerGeneration)))) or p3.activePinnedRequest ~= Methods then return end
				p3.activePinnedRequest = nil
				local Result = if p4.status == "succeeded" then p4.result else nil
				
				if Result == nil or Result.commentId ~= PinnedCommentId or Result.feedItemId ~= FeedItemId or Result.status ~= "Active" then return end
				local UserId = if Result.author == nil then nil else Result.author.userId
				
				if SessionFilters ~= nil and (SessionFilters.isCommentSessionHidden(PinnedCommentId) or UserId ~= nil and SessionFilters.isAuthorRecentlyBlocked(UserId)) then return end
				CommentsStore.upsertComments(commentsForUpsert({ Result }, Generation), OwnerGeneration)
				
				if ReactionStore.reconcile(FeedItemId, PinnedCommentId, Result.reactions, Generation) then
					cancelReactionRequest(PinnedCommentId)
					cancelIntentExpiry(PinnedCommentId)
					FeedItemIds[PinnedCommentId] = nil
				end
				CollectionStore.setPinnedComment(FeedItemId, PinnedCommentId)
			end)
		end
	end
	
	local function applyListCommentCount(FeedItemId, p3, OwnerGeneration)
		-- upvalues: CollectionStore (copy), T1 (ref), CommentsStore (copy)
		local CommentCount = p3.commentCount
		
		if CommentCount == nil then return end
		if CollectionStore.getPendingSubmission(FeedItemId) ~= nil then return end
		for _, Value in T1 do
			if Value.feedItemId == FeedItemId then return end
		end
		local DataResult = CommentsStore.getCachedMomentComments(FeedItemId).data(false)
		
		if DataResult == nil then return end
		local IsCommentCountIsCapped = p3.commentCountIsCapped == true
		
		if DataResult.count ~= CommentCount or (DataResult.countIsCapped == true) ~= IsCommentCountIsCapped then
			local Copy = table.clone(DataResult)
			Copy.count = CommentCount
			Copy.countIsCapped = IsCommentCountIsCapped
			CommentsStore.upsertMomentComments({ [FeedItemId] = Copy }, OwnerGeneration)
		end
	end
	
	Callback2 = function(FeedItemId, SessionId, p4, NextCursor): boolean
		-- upvalues: v1 (ref), Flag (ref), CommentsStore (copy), FFlagMomentsComments (upval), ReactionStore (copy), failInvalidContinuation (copy), CollectionStore (copy), p1 (copy), EventNames (upval), FetchPage (copy), observeRequest (upval), FFlagMomentsCommentsCountAnalyticsModule (upval), GetCommentsFailureReasonModule (upval), MomentsCommentsModule (upval), ReadStatusCode (copy), commentsForUpsert (copy), cancelReactionRequest (copy), T2 (copy), FeedItemIds (copy), FFlagMomentsCommentsListCountRefresh (upval), applyListCommentCount (copy), continueAfterMerge (copy), clearReactionsForFeed (copy), Callback2 (ref), FFlagMomentsCommentDeepLinks (upval), requestPinnedComment (copy), getSession (copy), cancelIntentExpiry (copy), errorCodeFrom (upval)
		local Session = getSession(FeedItemId, SessionId)
		
		if Session == nil or Session.activePageRequest ~= nil then
			return false
		end
		local OwnerGeneration = CommentsStore.getOwnerGeneration(false)
		local Generation = if FFlagMomentsComments then ReactionStore.getGeneration(false) else 0
		
		if p4 == "more" then
			if NextCursor == nil or Session.requestedCursors[NextCursor or "<initial>"] == true then
				failInvalidContinuation(FeedItemId)
				
				return false
			end
			Session.requestedCursors[NextCursor or "<initial>"] = true
		end
		if p4 == "initial" then
			CollectionStore.beginInitialLoad(FeedItemId)
		else
			CollectionStore.beginLoadMore(FeedItemId)
		end
		local AnalyticsSession = nil
		local Pagination = if p4 == "more" then "pagination" else Session.initialLoadType
		
		if FFlagMomentsComments and p1.getAnalyticsSession ~= nil then
			AnalyticsSession = p1.getAnalyticsSession(FeedItemId, SessionId)
			
			if AnalyticsSession ~= nil then
				AnalyticsSession.logEvent(EventNames.MomentCommentsListLoadAttempted, { loadType = Pagination })
			end
		end
		local Page = FetchPage({
			sort = "newest",
			feedItemId = FeedItemId,
			cursor = NextCursor
		}, p1.network)
		local Methods = { cancel = function() end }
		Session.activePageRequest = Methods
		Methods.cancel = observeRequest(Page, function(p5)
			-- upvalues: Session (copy), FeedItemId (copy), SessionId (copy), OwnerGeneration (copy), Flag (upval), v1 (upval), CommentsStore (upval), Methods (copy), FFlagMomentsComments (upval), AnalyticsSession (ref), Pagination (copy), FFlagMomentsCommentsCountAnalyticsModule (upval), EventNames (upval), GetCommentsFailureReasonModule (upval), MomentsCommentsModule (upval), ReadStatusCode (upval), commentsForUpsert (upval), Generation (copy), ReactionStore (upval), cancelReactionRequest (upval), T2 (upval), FeedItemIds (upval), FFlagMomentsCommentsListCountRefresh (upval), p4 (copy), applyListCommentCount (upval), CollectionStore (upval), continueAfterMerge (upval), clearReactionsForFeed (upval), Callback2 (upval), NextCursor (copy), cancelIntentExpiry (upval), errorCodeFrom (upval)
			if Flag or (v1 ~= Session or (Session.feedItemId ~= FeedItemId or (Session.sessionId ~= SessionId or (Session.ownerGeneration ~= OwnerGeneration or CommentsStore.getOwnerGeneration(false) ~= OwnerGeneration)))) or Session.activePageRequest ~= Methods then return end
			Session.activePageRequest = nil
			
			if FFlagMomentsComments and AnalyticsSession ~= nil then
				if p5.status == "succeeded" and p5.result ~= nil then
					local Data = { loadType = Pagination }
					
					if FFlagMomentsCommentsCountAnalyticsModule then
						Data.loadedCommentCount = tostring(#p5.result.comments)
					end
					AnalyticsSession.logEvent(EventNames.MomentCommentsListLoadSucceeded, Data)
				else
					local LogEventFunction: (any, any) -> () = AnalyticsSession.logEvent
					local MomentCommentsListLoadFailed = EventNames.MomentCommentsListLoadFailed
					LogEventFunction(MomentCommentsListLoadFailed, {
						loadType = Pagination,
						failureReason = GetCommentsFailureReasonModule(errorCodeFrom(p5), ReadStatusCode(p5, nil))
					})
				end
			end
			if p5.status == "succeeded" and p5.result ~= nil then
				if FFlagMomentsComments then
					CommentsStore.upsertComments(commentsForUpsert(p5.result.comments, Generation), OwnerGeneration)
					
					for _, Comment in p5.result.comments do
						if ReactionStore.reconcile(FeedItemId, Comment.commentId, Comment.reactions, Generation) then
							cancelReactionRequest(Comment.commentId)
							local CommentId = Comment.commentId
							cancelIntentExpiry(CommentId)
							FeedItemIds[Comment.commentId] = nil
						end
					end
				else
					CommentsStore.upsertComments(p5.result.comments, OwnerGeneration)
				end
				if FFlagMomentsCommentsListCountRefresh and p4 == "initial" then
					applyListCommentCount(FeedItemId, p5.result, OwnerGeneration)
				end
				local CompleteInitialLoadResult = if p4 == "initial" then CollectionStore.completeInitialLoad(FeedItemId, p5.result) else CollectionStore.completeLoadMore(FeedItemId, p5.result)
				continueAfterMerge(FeedItemId, SessionId, p5.result, CompleteInitialLoadResult.shouldContinuePaging)
			else
				local ErrorCodeFromResult = errorCodeFrom(p5)
				
				if FFlagMomentsComments and ErrorCodeFromResult == "MomentUnavailable" then
					clearReactionsForFeed(FeedItemId, ErrorCodeFromResult)
				end
				if p4 == "more" and ErrorCodeFromResult == "InvalidCursor" then
					if FFlagMomentsComments then
						Session.initialLoadType = "refresh"
					end
					CollectionStore.resetListSession(FeedItemId)
					table.clear(Session.requestedCursors)
					Callback2(FeedItemId, SessionId, "initial", nil)
				else
					if p4 == "more" and NextCursor ~= nil then
						Session.requestedCursors[NextCursor or "<initial>"] = nil
					end
					CollectionStore.failLoad(FeedItemId, p4, ErrorCodeFromResult)
				end
			end
		end)
		
		if not Flag and (v1 == Session and (Session.feedItemId == FeedItemId and (Session.sessionId == SessionId and (Session.ownerGeneration == OwnerGeneration and CommentsStore.getOwnerGeneration(false) == OwnerGeneration)))) then
			if FFlagMomentsCommentDeepLinks and p4 == "initial" then
				requestPinnedComment(Session, FeedItemId, SessionId)
			end
			return true
		else
			if Session.activePageRequest == Methods then
				Session.activePageRequest = nil
			end
			Methods.cancel()
			
			return false
		end
	end
	
	local function revokeViewerWrite(FeedItemId, OwnerGeneration)
		-- upvalues: CommentsStore (copy), markFeedUnavailable (copy)
		local DataResult = CommentsStore.getCachedMomentComments(FeedItemId).data(false)
		
		if DataResult == nil then
			markFeedUnavailable(FeedItemId, "ViewerNotEligibleToWrite")
		else
			local Copy = table.clone(DataResult)
			Copy.viewerCanWrite = false
			CommentsStore.upsertMomentComments({ [FeedItemId] = Copy }, OwnerGeneration)
		end
	end
	
	local function incrementMomentCommentCount(FeedItemId, OwnerGeneration)
		-- upvalues: CommentsStore (copy)
		local DataResult = CommentsStore.getCachedMomentComments(FeedItemId).data(false)
		
		if DataResult ~= nil and DataResult.count ~= nil and DataResult.countIsCapped ~= true then
			local Copy = table.clone(DataResult)
			Copy.count = DataResult.count + 1
			CommentsStore.upsertMomentComments({ [FeedItemId] = Copy }, OwnerGeneration)
		end
	end
	
	local function startPendingPost(p5, FeedItemId, SessionId, PendingSubmission, p6): boolean
		-- upvalues: v2 (ref), CommentsStore (copy), FFlagMomentsComments (upval), ReadRetryAfter (copy), AnalyticsSession (ref), EventNames (upval), PostComment (copy), p1 (copy), observeRequest (upval), Flag (ref), v1 (ref), CollectionStore (copy), incrementMomentCommentCount (copy), CommentPostedCallback (ref), ReadStatusCode (copy), MomentsCommentsModule (upval), setPostCooldown (copy), GetCommentsFailureReasonModule (upval), Set1 (upval), markFeedUnavailable (copy), revokeViewerWrite (copy), definitePostRejectionCode (upval)
		if v2 ~= nil then
			return false
		end
		local OwnerGeneration = CommentsStore.getOwnerGeneration(false)
		local StatusCode = nil
		local v4 = nil
		local Map = if FFlagMomentsComments then {
			[429] = {
				function(p7)
					-- upvalues: StatusCode (ref), v4 (ref), ReadRetryAfter (upval)
					StatusCode = p7.statusCode
					v4 = ReadRetryAfter(p7)
				end
			}
		} else nil
		local AnalyticsSession1 = AnalyticsSession
		
		if FFlagMomentsComments and AnalyticsSession1 ~= nil then
			AnalyticsSession1.logEvent(EventNames.MomentCommentPostAttempted)
		end
		local PostCommentResult = PostComment(FeedItemId, {
			text = PendingSubmission.text,
			clientRequestId = PendingSubmission.clientRequestId
		}, p1.network, Map)
		local Data = {
			analyticsSession = AnalyticsSession1,
			clientRequestId = PendingSubmission.clientRequestId,
			feedItemId = FeedItemId,
			sessionId = SessionId,
			ownerGeneration = OwnerGeneration,
			cancel = function() end
		}
		v2 = Data
		Data.cancel = observeRequest(PostCommentResult, function(p7)
			-- upvalues: v2 (upval), Data (copy), FeedItemId (copy), SessionId (copy), OwnerGeneration (copy), p5 (copy), Flag (upval), v1 (upval), CommentsStore (upval), CollectionStore (upval), incrementMomentCommentCount (upval), FFlagMomentsComments (upval), AnalyticsSession1 (copy), EventNames (upval), CommentPostedCallback (upval), ReadStatusCode (upval), StatusCode (ref), MomentsCommentsModule (upval), p6 (copy), setPostCooldown (upval), v4 (ref), GetCommentsFailureReasonModule (upval), Set1 (upval), markFeedUnavailable (upval), revokeViewerWrite (upval), definitePostRejectionCode (upval)
			if v2 ~= Data or Data.feedItemId ~= FeedItemId or Data.sessionId ~= SessionId or Data.ownerGeneration ~= OwnerGeneration or (Flag or (v1 ~= p5 or (p5.feedItemId ~= FeedItemId or (p5.sessionId ~= SessionId or (p5.ownerGeneration ~= OwnerGeneration or CommentsStore.getOwnerGeneration(false) ~= OwnerGeneration))))) then return end
			v2 = nil
			local PendingSubmission = CollectionStore.getPendingSubmission(FeedItemId)
			
			if PendingSubmission == nil or PendingSubmission.clientRequestId ~= Data.clientRequestId then return end
			if p7.status == "succeeded" and p7.result ~= nil then
				CommentsStore.upsertComments({ p7.result }, OwnerGeneration)
				CollectionStore.resolvePendingSubmission(FeedItemId, p7.result)
				incrementMomentCommentCount(FeedItemId, OwnerGeneration)
				
				if FFlagMomentsComments and AnalyticsSession1 ~= nil then
					AnalyticsSession1.logEvent(EventNames.MomentCommentPostResult, { outcome = "success", commentId = p7.result.commentId })
				end
				if FFlagMomentsComments then
					local Callback: (any) -> () = CommentPostedCallback
					CommentPostedCallback = nil
					
					if Callback ~= nil then
						Callback(p7.result.text)
					end
				end
			elseif FFlagMomentsComments then
				local StatusCode1: number = ReadStatusCode(p7, StatusCode)
				local ParseCommentsErrorResult = MomentsCommentsModule.parseCommentsError(p7.error)
				local ErrorCode = if ParseCommentsErrorResult == nil then nil else ParseCommentsErrorResult.errorCode
				local DefinitePostRejectionCodeResult = definitePostRejectionCode(StatusCode1, ErrorCode)
				
				if p6 and DefinitePostRejectionCodeResult ~= nil and (StatusCode1 == 429 or ParseCommentsErrorResult == nil) then
					DefinitePostRejectionCodeResult = nil
				end
				if StatusCode1 == 429 then
					setPostCooldown(v4)
				end
				if AnalyticsSession1 ~= nil then
					AnalyticsSession1.logEvent(EventNames.MomentCommentPostResult, {
						outcome = if DefinitePostRejectionCodeResult == nil then "unknown" else "rejected",
						failureReason = GetCommentsFailureReasonModule(if ParseCommentsErrorResult == nil then nil else ParseCommentsErrorResult.errorCode, StatusCode1)
					})
				end
				if DefinitePostRejectionCodeResult == nil then
					CollectionStore.markPendingOutcomeUnknown(FeedItemId)
				else
					CollectionStore.rejectPendingSubmission(FeedItemId, DefinitePostRejectionCodeResult)
					
					if Set1[DefinitePostRejectionCodeResult] then
						markFeedUnavailable(FeedItemId, DefinitePostRejectionCodeResult)
						
						return
					end
					if DefinitePostRejectionCodeResult == "ViewerNotEligibleToWrite" then
						revokeViewerWrite(FeedItemId, OwnerGeneration)
						
						return
					end
				end
			else
				local ParseCommentsErrorResult1 = MomentsCommentsModule.parseCommentsError(p7.error)
				
				if ParseCommentsErrorResult1 == nil or ParseCommentsErrorResult1.errorCode ~= "TextFilterRejected" and ParseCommentsErrorResult1.errorCode ~= "RateLimited" then
					CollectionStore.markPendingOutcomeUnknown(FeedItemId)
				else
					CollectionStore.rejectPendingSubmission(FeedItemId, ParseCommentsErrorResult1.errorCode)
					
					if FFlagMomentsComments then
						CommentPostedCallback = nil
					end
				end
			end
		end)
		
		if not Flag and (v1 == p5 and (p5.feedItemId == FeedItemId and (p5.sessionId == SessionId and (p5.ownerGeneration == OwnerGeneration and CommentsStore.getOwnerGeneration(false) == OwnerGeneration)))) then
			return true
		end
		if v2 == Data then
			v2 = nil
		end
		Data.cancel()
		
		return false
	end
	
	local function decrementMomentCommentCount(p5, p6)
		-- upvalues: CommentsStore (copy)
		local DataResult = CommentsStore.getCachedMomentComments(p5).data(false)
		
		if not (DataResult == nil or DataResult.count == nil or DataResult.countIsCapped == true or DataResult.count <= 0) then
			local Copy = table.clone(DataResult)
			Copy.count = DataResult.count - 1
			CommentsStore.upsertMomentComments({ [p5] = Copy }, p6)
		end
	end
	
	local function removeDeletedComment(FeedItemId, Value, OwnerGeneration)
		-- upvalues: SessionFilters (copy), CollectionStore (copy), FFlagMomentsComments (upval), cancelReactionRequest (copy), T2 (copy), FeedItemIds (copy), ReactionStore (copy), decrementMomentCommentCount (copy), cancelIntentExpiry (copy)
		if SessionFilters ~= nil then
			SessionFilters.hideCommentForSession(Value)
		end
		local v4 = CollectionStore.getState(FeedItemId)(false)
		
		if table.find(v4.orderedCommentIds, Value) ~= nil or table.find(v4.stickyPostedCommentIds, Value) ~= nil then
			CollectionStore.removeCommentId(FeedItemId, Value)
		end
		if FFlagMomentsComments then
			cancelReactionRequest(Value)
			cancelIntentExpiry(Value)
			FeedItemIds[Value] = nil
			ReactionStore.clearComment(Value)
		end
		decrementMomentCommentCount(FeedItemId, OwnerGeneration)
	end
	
	local function cancelActiveDeletes() --[[ Line: 1641 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: T1 (ref)
		local T = T1
		T1 = {}
		
		for _, Value in T do
			Value.cancel()
		end
	end
	
	local function cancelActivePost(IsOwnerGenerationMatch)
		-- upvalues: v2 (ref), FFlagMomentsComments (upval), CommentsStore (copy), EventNames (upval), CollectionStore (copy)
		local v4 = v2
		v2 = nil
		
		if v4 == nil then return end
		if FFlagMomentsComments and v4.analyticsSession ~= nil and v4.ownerGeneration == CommentsStore.getOwnerGeneration(false) then
			v4.analyticsSession.logEvent(EventNames.MomentCommentPostResult, { outcome = "cancelled", failureReason = "cancelled" })
		end
		v4.cancel()
		
		if IsOwnerGenerationMatch then
			local PendingSubmission = CollectionStore.getPendingSubmission(v4.feedItemId)
			
			if PendingSubmission ~= nil and PendingSubmission.clientRequestId == v4.clientRequestId then
				CollectionStore.markPendingOutcomeUnknown(v4.feedItemId)
			end
		end
	end
	
	local function retireActiveSession(p5)
		-- upvalues: FFlagMomentsComments (upval), CommentPostedCallback (ref), v1 (ref), cancelActivePost (copy), AnalyticsSession (ref), cancelActivePage (copy)
		if FFlagMomentsComments and not p5 then
			CommentPostedCallback = nil
		end
		local v4 = v1
		v1 = nil
		
		if v4 ~= nil then
			cancelActivePage(v4)
		end
		cancelActivePost(p5)
		
		if FFlagMomentsComments and not p5 then
			AnalyticsSession = nil
		end
	end
	
	local function ensureInitialLoad(FeedItemId, SessionId)
		-- upvalues: v1 (ref), Flag (ref), CommentsStore (copy), CollectionStore (copy), LoadStatus (upval), Callback2 (ref), getSession (copy)
		if getSession(FeedItemId, SessionId) == nil then
			return false
		end
		local v4 = CollectionStore.getState(FeedItemId)(false)
		
		if v4.initialLoadStatus == LoadStatus.Idle and v4.loadMoreStatus ~= LoadStatus.Loading then
			return Callback2(FeedItemId, SessionId, "initial", nil)
		else
			return false
		end
	end
	
	local function loadMore(FeedItemId, SessionId)
		-- upvalues: CollectionStore (copy), LoadStatus (upval), Callback2 (ref)
		local v4 = CollectionStore.getState(FeedItemId)(false)
		
		if v4.hasMore == true and v4.initialLoadStatus ~= LoadStatus.Loading and v4.loadMoreStatus ~= LoadStatus.Loading and v4.loadMoreStatus ~= LoadStatus.Failed then
			return Callback2(FeedItemId, SessionId, "more", v4.nextCursor)
		else
			return false
		end
	end
	
	local function retryInitial(p5, SessionId)
		-- upvalues: v1 (ref), Flag (ref), CommentsStore (copy), FFlagMomentsComments (upval), CollectionStore (copy), LoadStatus (upval), ensureInitialLoad (copy), cancelActivePage (copy), getSession (copy)
		local Session = getSession(p5, SessionId)
		
		if Session == nil then
			return false
		end
		if FFlagMomentsComments and CollectionStore.getState(p5)(false).initialLoadStatus == LoadStatus.Success then
			Session.initialLoadType = "refresh"
		end
		cancelActivePage(Session)
		table.clear(Session.requestedCursors)
		CollectionStore.resetListSession(p5)
		
		return ensureInitialLoad(p5, SessionId)
	end
	
	local function resolveCommentAuthor(PinnedCommentId) --[[ Line: 1807 | Recovered 4 calls inlined by the compiler ]]
		-- upvalues: CommentsStore (copy)
		local DataResult = CommentsStore.getCachedComment(PinnedCommentId).data(false)
		
		return if DataResult == nil or DataResult.author == nil then nil else DataResult.author.userId
	end
	
	local function containsCommentByAuthor(List, p5): boolean
		-- upvalues: CommentsStore (copy), resolveCommentAuthor (copy)
		for _, Value in List do
			if resolveCommentAuthor(Value) == p5 then
				return true
			end
		end
		return false
	end
	
	local Effect = SignalsModule.createEffect(function(p6)
		-- upvalues: CommentsStore (copy), OwnerGeneration (ref), FFlagMomentsComments (upval), CommentPostedCallback (ref), v1 (ref), v2 (ref), EventNames (upval), AnalyticsSession (ref), T1 (ref), clearReactionState (copy), Callback1 (ref), Signal2 (copy), CollectionStore (copy), cancelActivePage (copy), clearPostCooldown (copy), cancelActiveDeletes (copy)
		local OwnerGeneration1 = CommentsStore.getOwnerGeneration(p6)
		
		if OwnerGeneration1 == OwnerGeneration then return end
		OwnerGeneration = OwnerGeneration1
		
		if FFlagMomentsComments then
			CommentPostedCallback = nil
		end
		local v4 = v1
		v1 = nil
		
		if v4 ~= nil then
			cancelActivePage(v4)
		end
		local ActivePinnedRequest = v2
		v2 = nil
		
		if ActivePinnedRequest ~= nil then
			if FFlagMomentsComments and ActivePinnedRequest.analyticsSession ~= nil and ActivePinnedRequest.ownerGeneration == CommentsStore.getOwnerGeneration(false) then
				ActivePinnedRequest.analyticsSession.logEvent(EventNames.MomentCommentPostResult, { outcome = "cancelled", failureReason = "cancelled" })
			end
			ActivePinnedRequest.cancel()
		end
		if FFlagMomentsComments then
			AnalyticsSession = nil
		end
		cancelActiveDeletes()
		if FFlagMomentsComments then
			clearReactionState()
		end
		if FFlagMomentsComments then
			clearPostCooldown()
		end
		CollectionStore.clear()
	end)
	
	return {
		acquireSession = function(FeedItemId, SessionId)
			-- upvalues: Flag (ref), FFlagMomentsComments (upval), CatalogStore (copy), CommentsStore (copy), v1 (ref), CollectionStore (copy), CommentPostedCallback (ref), cancelActivePost (copy), AnalyticsSession (ref), cancelActivePage (copy)
			if Flag then
				return function() end
			end
			if FFlagMomentsComments and CatalogStore ~= nil and CatalogStore.getAndFetchEmojiSets ~= nil then
				CatalogStore.getAndFetchEmojiSets()
			end
			local OwnerGeneration = CommentsStore.getOwnerGeneration(false)
			local v4 = v1
			
			if v4 == nil or v4.feedItemId ~= FeedItemId or v4.sessionId ~= SessionId or v4.ownerGeneration ~= OwnerGeneration then
				local IsOwnerGenerationMatch: boolean = v4 ~= nil and (v4.feedItemId == FeedItemId and v4.ownerGeneration == OwnerGeneration)
				
				if FFlagMomentsComments and not IsOwnerGenerationMatch then
					CommentPostedCallback = nil
				end
				local v5 = v1
				v1 = nil
				
				if v5 ~= nil then
					cancelActivePage(v5)
				end
				cancelActivePost(IsOwnerGenerationMatch)
				
				if FFlagMomentsComments and not IsOwnerGenerationMatch then
					AnalyticsSession = nil
				end
				CollectionStore.selectFeed(FeedItemId, OwnerGeneration)
				v4 = {
					refCount = 0,
					activePageRequest = nil,
					activePinnedRequest = nil,
					hasRequestedPinnedComment = false,
					initialLoadType = "initial",
					feedItemId = FeedItemId,
					sessionId = SessionId,
					ownerGeneration = OwnerGeneration,
					requestedCursors = {}
				}
				v1 = v4
				CollectionStore.beginListSession(FeedItemId)
			elseif v4.refCount == 0 then
				CollectionStore.resetListSession(FeedItemId)
			end
			local v6 = v4
			v6.refCount += 1
			local Flag1 = false
			
			return function()
				-- upvalues: Flag1 (ref), v1 (upval), v6 (copy), cancelActivePage (upval)
				if Flag1 then return end
				Flag1 = true
				local v7 = v1
				
				if v7 == nil or v7 ~= v6 then return end
				v7.refCount = math.max(0, v7.refCount - 1)
				
				if v7.refCount == 0 then
					cancelActivePage(v7)
				end
			end
		end,
		ensureInitialLoad = ensureInitialLoad,
		loadMore = loadMore,
		retryInitial = retryInitial,
		retryLoadMore = function(FeedItemId, SessionId)
			-- upvalues: v1 (ref), Flag (ref), CommentsStore (copy), CollectionStore (copy), LoadStatus (upval), retryInitial (copy), Callback2 (ref), getSession (copy)
			local Session = getSession(FeedItemId, SessionId)
			
			if Session == nil then
				return false
			end
			local v4 = CollectionStore.getState(FeedItemId)(false)
			
			if v4.hasMore ~= true or v4.initialLoadStatus == LoadStatus.Loading or v4.loadMoreStatus == LoadStatus.Loading then
				return false
			elseif v4.nextCursor == nil or Session.requestedCursors[v4.nextCursor or "<initial>"] == true then
				return retryInitial(FeedItemId, SessionId)
			else
				return Callback2(FeedItemId, SessionId, "more", v4.nextCursor)
			end
		end,
		submitComment = function(FeedItemId, SessionId, p6)
			-- upvalues: v1 (ref), Flag (ref), CommentsStore (copy), v2 (ref), CollectionStore (copy), FFlagMomentsComments (upval), Signal (copy), NowMs (copy), Callback1 (ref), Signal2 (copy), p1 (copy), AnalyticsSession (ref), CommentPostedCallback (ref), startPendingPost (copy), clearPostCooldown (copy), getSession (copy), isPostCoolingDown (copy)
			local Session = getSession(FeedItemId, SessionId)
			
			if Session == nil or v2 ~= nil or CollectionStore.getPendingSubmission(FeedItemId) ~= nil then
				return false
			end
			if FFlagMomentsComments then
				local IsPostCoolingDown: boolean = isPostCoolingDown()
				if IsPostCoolingDown then
					return false
				end
			end
			local BeginPendingSubmissionResult = CollectionStore.beginPendingSubmission(FeedItemId, p6)
			local PendingSubmission = CollectionStore.getPendingSubmission(FeedItemId)
			
			if PendingSubmission == nil or PendingSubmission.clientRequestId ~= BeginPendingSubmissionResult then
				return false
			end
			if FFlagMomentsComments and p1.getAnalyticsSession ~= nil then
				AnalyticsSession = p1.getAnalyticsSession(FeedItemId, SessionId)
			end
			if FFlagMomentsComments and p1.getCommentPostedCallback ~= nil then
				CommentPostedCallback = p1.getCommentPostedCallback(FeedItemId, SessionId)
			end
			return (startPendingPost(Session, FeedItemId, SessionId, PendingSubmission))
		end,
		retryPendingSubmission = function(FeedItemId, SessionId)
			-- upvalues: v1 (ref), Flag (ref), CommentsStore (copy), v2 (ref), CollectionStore (copy), FFlagMomentsComments (upval), Signal (copy), NowMs (copy), Callback1 (ref), Signal2 (copy), startPendingPost (copy), clearPostCooldown (copy), getSession (copy), isPostCoolingDown (copy)
			local Session = getSession(FeedItemId, SessionId)
			
			if Session == nil or v2 ~= nil then
				return false
			end
			local PendingSubmission = CollectionStore.getPendingSubmission(FeedItemId)
			
			if PendingSubmission == nil or PendingSubmission.status ~= "OutcomeUnknown" then
				return false
			end
			if FFlagMomentsComments then
				local IsPostCoolingDown: boolean = isPostCoolingDown()
				if IsPostCoolingDown then
					return false
				end
			end
			CollectionStore.markPendingSending(FeedItemId)
			local PendingSubmission1 = CollectionStore.getPendingSubmission(FeedItemId)
			
			return PendingSubmission1 ~= nil and PendingSubmission1.clientRequestId == PendingSubmission.clientRequestId and startPendingPost(Session, FeedItemId, SessionId, PendingSubmission1, true)
		end,
		editPendingSubmission = function(p6, p7): boolean
			-- upvalues: v1 (ref), Flag (ref), CommentsStore (copy), v2 (ref), CollectionStore (copy), getSession (copy)
			if getSession(p6, p7) == nil or v2 ~= nil then
				return false
			end
			local PendingSubmission = CollectionStore.getPendingSubmission(p6)
			
			if PendingSubmission == nil or PendingSubmission.status ~= "OutcomeUnknown" then
				return false
			else
				CollectionStore.rejectPendingSubmission(p6, "SubmissionOutcomeUnknown")
				
				return true
			end
		end,
		getPostCooldownUntilMs = Signal,
		ensureReactionPresent = if FFlagMomentsComments then ensureReactionPresent else rejectReactionMutation,
		ensureReactionAbsent = if FFlagMomentsComments then ensureReactionAbsent else rejectReactionMutation,
		clearReactionState = if FFlagMomentsComments then clearReactionState else noOp,
		deleteComment = function(FeedItemId, Key, Callback2, Callback): boolean
			-- upvalues: Flag (ref), T1 (ref), CommentsStore (copy), FFlagMomentsComments (upval), p1 (copy), v1 (ref), FFlagMomentsCommentActionsRealtimeModule (upval), DeleteComment (copy), FFlagMomentsCommentsListCountRefresh (upval), observeRequest (upval), MomentsCommentsModule (upval), ReadStatusCode (copy), GetCommentsFailureReasonModule (upval), removeDeletedComment (copy), errorCodeFrom (upval)
			if Flag or T1[Key] ~= nil then
				return false
			end
			local OwnerGeneration = CommentsStore.getOwnerGeneration(false)
			local Callback1 = nil
			
			if FFlagMomentsComments and p1.getCommentDeletedCallback ~= nil then
				local v4 = v1
				
				if v4 ~= nil and v4.feedItemId == FeedItemId then
					Callback1 = p1.getCommentDeletedCallback(FeedItemId, v4.sessionId)
				end
			end
			local AnalyticsSession = nil
			
			if FFlagMomentsCommentActionsRealtimeModule then
				local v5 = v1
				AnalyticsSession = if p1.getAnalyticsSession == nil or v5 == nil or v5.feedItemId ~= FeedItemId then nil else p1.getAnalyticsSession(FeedItemId, v5.sessionId)
			end
			local DeleteCommentResult = DeleteComment(FeedItemId, Key, p1.network)
			
			if FFlagMomentsCommentActionsRealtimeModule and AnalyticsSession ~= nil then
				AnalyticsSession.logRealtimeEvent("MomentsCommentDelete", { status = "attempted" })
			end
			local Data = {
				cancel = function() end,
				feedItemId = if FFlagMomentsCommentsListCountRefresh then FeedItemId else nil
			}
			T1[Key] = Data
			Data.cancel = observeRequest(DeleteCommentResult, function(p6)
				-- upvalues: T1 (upval), Key (copy), Data (copy), Flag (upval), CommentsStore (upval), OwnerGeneration (copy), MomentsCommentsModule (upval), ReadStatusCode (upval), FFlagMomentsCommentActionsRealtimeModule (upval), AnalyticsSession (ref), GetCommentsFailureReasonModule (upval), removeDeletedComment (upval), FeedItemId (copy), FFlagMomentsComments (upval), Callback (copy), Callback2 (copy), Callback1 (ref), errorCodeFrom (upval)
				if T1[Key] ~= Data then return end
				T1[Key] = nil
				
				if Flag or CommentsStore.getOwnerGeneration(false) ~= OwnerGeneration then return end
				local ParseCommentsErrorResult = MomentsCommentsModule.parseCommentsError(p6.error)
				local IsStatusCodeMatch: boolean = ReadStatusCode(p6, nil) == 404 or ParseCommentsErrorResult ~= nil and ParseCommentsErrorResult.errorCode == "CommentNotFound"
				
				if FFlagMomentsCommentActionsRealtimeModule and AnalyticsSession ~= nil then
					if p6.status == "succeeded" then
						AnalyticsSession.logRealtimeEvent("MomentsCommentDelete", { status = "succeeded" })
					elseif IsStatusCodeMatch then
						AnalyticsSession.logRealtimeEvent("MomentsCommentDelete", { status = "already_deleted" })
					else
						local LogRealtimeEventFunction: (any, any) -> () = AnalyticsSession.logRealtimeEvent
						LogRealtimeEventFunction("MomentsCommentDelete", {
							status = "failed",
							failureReason = GetCommentsFailureReasonModule(errorCodeFrom(p6), ReadStatusCode(p6, nil))
						})
					end
				end
				if p6.status == "succeeded" or IsStatusCodeMatch then
					removeDeletedComment(FeedItemId, Key, OwnerGeneration)
					
					if FFlagMomentsComments and p6.status == "succeeded" and Callback ~= nil then
						Callback()
					end
				elseif Callback2 ~= nil then
					Callback2()
				end
				if FFlagMomentsComments and p6.status == "succeeded" and Callback1 ~= nil then
					Callback1()
				end
			end)
			
			return true
		end,
		hideCommentsByAuthor = function(p6, p7)
			-- upvalues: Flag (ref), SessionFilters (copy), CollectionStore (copy), CommentsStore (copy), resolveCommentAuthor (copy), v1 (ref), loadMore (copy)
			if Flag then return end
			if SessionFilters ~= nil then
				SessionFilters.markAuthorRecentlyBlocked(p7)
			end
			local v4 = CollectionStore.getState(p6)(false)
			local Flag1 = false
			
			for _, OrderedCommentId in v4.orderedCommentIds do
				if resolveCommentAuthor(OrderedCommentId) == p7 then
					Flag1 = true
					break
				end
			end
			local Flag2 = false
			
			if Flag1 then
				Flag2 = true
			else
				local Flag3 = false
				
				for _, StickyPostedCommentId in v4.stickyPostedCommentIds do
					if resolveCommentAuthor(StickyPostedCommentId) == p7 then
						Flag3 = true
						break
					end
				end
				if Flag3 then
					Flag2 = true
				elseif v4.pinnedCommentId ~= nil then
					if resolveCommentAuthor(v4.pinnedCommentId) == p7 then
						Flag2 = true
					end
				end
			end
			if Flag2 then
				CollectionStore.removeCommentIdsByAuthor(p6, p7, resolveCommentAuthor)
				local v5 = v1
				
				if v5 ~= nil and #CollectionStore.getState(p6)(false).orderedCommentIds == 0 then
					loadMore(p6, v5.sessionId)
				end
			end
		end,
		restoreCommentsByAuthor = function(p8, p9)
			-- upvalues: Flag (ref), SessionFilters (copy), v1 (ref), retryInitial (copy)
			if Flag then return end
			if SessionFilters ~= nil then
				if not SessionFilters.isAuthorRecentlyBlocked(p9) then return end
				SessionFilters.unmarkAuthorRecentlyBlocked(p9)
			end
			local v6 = v1
			
			if v6 ~= nil then
				retryInitial(p8, v6.sessionId)
			end
		end,
		dispose = function()
			-- upvalues: Flag (ref), Effect (copy), FFlagMomentsComments (upval), CommentPostedCallback (ref), v1 (ref), v2 (ref), CommentsStore (copy), EventNames (upval), AnalyticsSession (ref), T1 (ref), clearReactionState (copy), Callback1 (ref), Signal2 (copy), CollectionStore (copy), cancelActivePage (copy), clearPostCooldown (copy), cancelActiveDeletes (copy)
			if Flag then return end
			Flag = true
			Effect()
			
			if FFlagMomentsComments then
				CommentPostedCallback = nil
			end
			local v6 = v1
			v1 = nil
			
			if v6 ~= nil then
				cancelActivePage(v6)
			end
			local ActivePinnedRequest = v2
			v2 = nil
			
			if ActivePinnedRequest ~= nil then
				if FFlagMomentsComments and ActivePinnedRequest.analyticsSession ~= nil and ActivePinnedRequest.ownerGeneration == CommentsStore.getOwnerGeneration(false) then
					ActivePinnedRequest.analyticsSession.logEvent(EventNames.MomentCommentPostResult, { outcome = "cancelled", failureReason = "cancelled" })
				end
				ActivePinnedRequest.cancel()
			end
			if FFlagMomentsComments then
				AnalyticsSession = nil
			end
			cancelActiveDeletes()
			if FFlagMomentsComments then
				clearReactionState()
			end
			if FFlagMomentsComments then
				clearPostCooldown()
			end
			CollectionStore.clear()
		end
	}
end