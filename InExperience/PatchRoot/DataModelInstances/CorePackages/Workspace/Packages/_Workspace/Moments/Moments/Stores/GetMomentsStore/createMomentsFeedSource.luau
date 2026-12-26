-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 11.1ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local _ = require(Parent.Signals)
local PromiseModule = require(Parent.Promise)
local MomentsCommonModule = require(Parent.MomentsCommon)
local MomentsTypesModule = require(Parent.MomentsTypes)
local SharedFlagsModule = require(Parent.SharedFlags)
local _ = require(Moments.Components.Feed)
local Analytics = MomentsCommonModule.Analytics
local RecommendationSource = MomentsCommonModule.Analytics.RecommendationSource
local _ = require(Moments.SignalTracker)
local MomentsGetMomentsTrendingStoreModule = require(Parent.DataHydration.MomentsGetMomentsTrendingStore)
local MomentsGetPostAssetStoreModule = require(Parent.DataHydration.MomentsGetPostAssetStore)
local _ = require(Parent.DataHydration.MomentsStoreTypes)
local CreatePendingFeedGetterModule = require(script.Parent.createPendingFeedGetter)
local MomentsGetMomentsUserStoreModule = require(Parent.DataHydration.MomentsGetMomentsUserStore)
local GetLocalUserIdModule = require(Moments.Utils.getLocalUserId)
local FetchMomentsByIdsModule = require(script.Parent.fetchMomentsByIds)
local DeferAvatarMomentFeedItemsModule = require(script.Parent.deferAvatarMomentFeedItems)
local HydrateAvatarMomentFeedItemsModule = require(script.Parent.hydrateAvatarMomentFeedItems)
local ShouldShowMomentInFeedModule = require(script.Parent.shouldShowMomentInFeed)
local ReportUnavailableFeedItemModule = require(script.Parent.reportUnavailableFeedItem)
local GetDeepLinkStoreModule = require(Moments.Stores.GetDeepLinkStore)
local _ = require(Moments.Stores.GetDeepLinkStore.createDeepLinkStore)
local GetReactionsStoreModule = require(Moments.Stores.GetReactionsStore)
local GetShareCountsStoreModule = require(Moments.Stores.GetShareCountsStore)
local FFlagMomentsOptimisticProfilePending = SharedFlagsModule.FFlagMomentsOptimisticProfilePending
local FFlagMomentsModeratedMomentPageModule = require(Moments.Flags.FFlagMomentsModeratedMomentPage)
local FFlagMomentsComments = SharedFlagsModule.FFlagMomentsComments
local FFlagMomentsRenderAvatarPostsInFeed = SharedFlagsModule.FFlagMomentsRenderAvatarPostsInFeed
local FFlagMomentsDeferAvatarPostsHydration = SharedFlagsModule.FFlagMomentsDeferAvatarPostsHydration
local FFlagMomentsCommentDeepLinks = SharedFlagsModule.FFlagMomentsCommentDeepLinks
local MomentsGetMomentsCommentsStoreModule = if FFlagMomentsComments then require(Parent.DataHydration.MomentsGetMomentsCommentsStore) else nil
local MomentStatus = MomentsTypesModule.Enums.MomentStatus

local function withCommentsSeeding(OnAccepted, p1, p2, p3)
	return if p1 == nil or p2 == nil or p3 == nil then OnAccepted else function()
		-- upvalues: OnAccepted (copy), p1 (copy), p3 (copy), p2 (copy)
		if OnAccepted ~= nil then
			OnAccepted()
		end
		p1.upsertMomentComments(p3, p2)
	end
end

local function defaultFetchDeepLinkedMoments(p1, p2)
	-- upvalues: PromiseModule (copy), FetchMomentsByIdsModule (copy)
	return PromiseModule.resolve():andThen(function()
		-- upvalues: FetchMomentsByIdsModule (upval), p1 (copy), p2 (copy)
		return FetchMomentsByIdsModule({ p1 }, p2)
	end)
end

local function mergeCommentsByFeedItemId(p1, CommentsByFeedItemId) --[[ Line: 113 | Recovered 1 call inlined by the compiler ]]
	if CommentsByFeedItemId == nil then
		return p1
	end
	local p2 = p1 or {}
	
	for i, Value in CommentsByFeedItemId do
		p2[i] = Value
	end
	return p2
end

local function hasDeepLinkIdentity(Moment, DeepLinkedMomentId): boolean --[[ Line: 127 | Recovered 5 calls inlined by the compiler ]]
	if Moment.momentId == DeepLinkedMomentId then
		return true
	else
		local RecommendationMetadata = Moment.recommendationMetadata
		
		return RecommendationMetadata ~= nil and RecommendationMetadata.feedItemId == DeepLinkedMomentId
	end
end

local function findDeepLinkTarget(List, p3)
	-- upvalues: hasDeepLinkIdentity (copy)
	for _, Value in List do
		local HasDeepLinkIdentity: boolean = hasDeepLinkIdentity(Value, p3)
		if HasDeepLinkIdentity then
			return Value
		end
	end
	return nil
end

local function makeUnavailableMomentItem(TargetId, Moments, Moments1)
	-- upvalues: MomentStatus (copy), hasDeepLinkIdentity (copy)
	local v1 = nil
	
	for _, Moment in Moments do
		local HasDeepLinkIdentity: boolean = hasDeepLinkIdentity(Moment, TargetId)
		if HasDeepLinkIdentity then
			v1 = Moment
			break
		end
	end
	if not v1 then
		v1 = nil
		
		for _, Value in Moments1 do
			local HasDeepLinkIdentity: boolean = hasDeepLinkIdentity(Value, TargetId)
			if HasDeepLinkIdentity then
				v1 = Value
				break
			end
		end
	end
	return {
		kind = "unavailableMoment",
		targetId = TargetId,
		isModerated = v1 ~= nil and (v1.status ~= MomentStatus.Deleted and v1.isModerated == true)
	}
end

local function loadDeepLinkedMomentsForUnavailableDialog(Callback, DeepLinkedMomentId, DeepLinkedMomentTargetIdType, DeepLinkFetchTimeoutSeconds)
	-- upvalues: PromiseModule (copy)
	local v2, v3 = PromiseModule.race({
		Callback(DeepLinkedMomentId, DeepLinkedMomentTargetIdType):catch(function()
			return nil
		end),
		(PromiseModule.delay(DeepLinkFetchTimeoutSeconds):andThen(function()
			return nil
		end))
	}):await()
	
	return if v2 and type(v3) == "table" then v3 else nil
end

return function(Callback, p4)
	-- upvalues: MomentsGetMomentsTrendingStoreModule (copy), FFlagMomentsComments (copy), MomentsGetMomentsCommentsStoreModule (copy), GetDeepLinkStoreModule (copy), defaultFetchDeepLinkedMoments (copy), FFlagMomentsOptimisticProfilePending (copy), GetLocalUserIdModule (copy), CreatePendingFeedGetterModule (copy), MomentsGetMomentsUserStoreModule (copy), RecommendationSource (copy), GetReactionsStoreModule (copy), GetShareCountsStoreModule (copy), ShouldShowMomentInFeedModule (copy), FFlagMomentsCommentDeepLinks (copy), loadDeepLinkedMomentsForUnavailableDialog (copy), FFlagMomentsModeratedMomentPageModule (copy), makeUnavailableMomentItem (copy), Analytics (copy), ReportUnavailableFeedItemModule (copy), FFlagMomentsRenderAvatarPostsInFeed (copy), FFlagMomentsDeferAvatarPostsHydration (copy), DeferAvatarMomentFeedItemsModule (copy), MomentsGetPostAssetStoreModule (copy), HydrateAvatarMomentFeedItemsModule (copy), mergeCommentsByFeedItemId (copy), hasDeepLinkIdentity (copy)
	local p5 = p4 or {}
	local MomentsGetMomentsTrendingStoreModuleResult = if p5.trendingStore == nil then MomentsGetMomentsTrendingStoreModule(false) else p5.trendingStore
	local CommentsStore = nil
	
	if FFlagMomentsComments then
		CommentsStore = p5.commentsStore
		
		if CommentsStore == nil and MomentsGetMomentsCommentsStoreModule ~= nil then
			CommentsStore = MomentsGetMomentsCommentsStoreModule(false)
		end
	end
	local DeepLinkStore = p5.deepLinkStore or GetDeepLinkStoreModule()
	local FetchDeepLinkedMoments = p5.fetchDeepLinkedMoments or defaultFetchDeepLinkedMoments
	local DeepLinkFetchTimeoutSeconds = p5.deepLinkFetchTimeoutSeconds or 20
	local NextCursor = nil
	local GetPendingItems = nil
	
	if FFlagMomentsOptimisticProfilePending then
		local LocalUserId = p5.localUserId or GetLocalUserIdModule()
		
		if LocalUserId ~= nil then
			GetPendingItems = CreatePendingFeedGetterModule(LocalUserId, p5.userStore or MomentsGetMomentsUserStoreModule(false))
		end
	end
	return {
		id = "trending",
		getPendingItems = GetPendingItems,
		recommendationSource = RecommendationSource.Trending,
		fetchAsync = function(p6)
			-- upvalues: CommentsStore (ref), NextCursor (ref), p5 (copy), MomentsGetMomentsTrendingStoreModuleResult (copy), Callback (copy), GetReactionsStoreModule (upval), GetShareCountsStoreModule (upval), DeepLinkStore (copy), ShouldShowMomentInFeedModule (upval), FFlagMomentsCommentDeepLinks (upval), loadDeepLinkedMomentsForUnavailableDialog (upval), FetchDeepLinkedMoments (copy), DeepLinkFetchTimeoutSeconds (copy), FFlagMomentsModeratedMomentPageModule (upval), makeUnavailableMomentItem (upval), FFlagMomentsComments (upval), FFlagMomentsOptimisticProfilePending (upval), Analytics (upval), RecommendationSource (upval), ReportUnavailableFeedItemModule (upval), FFlagMomentsRenderAvatarPostsInFeed (upval), FFlagMomentsDeferAvatarPostsHydration (upval), DeferAvatarMomentFeedItemsModule (upval), MomentsGetPostAssetStoreModule (upval), HydrateAvatarMomentFeedItemsModule (upval), mergeCommentsByFeedItemId (upval), hasDeepLinkIdentity (upval)
			local OwnerGeneration = if CommentsStore == nil then nil else CommentsStore.getOwnerGeneration(false)
			local SignalTracker = p5.signalTracker
			local SignalsPayload = if SignalTracker then SignalTracker:getSignalsPayload() else nil
			local v2, v3 = MomentsGetMomentsTrendingStoreModuleResult.getTrending(Callback(false), p6 or NextCursor, SignalsPayload):await()
			
			if not v2 then
				error(v3)
			end
			local CommentsByFeedItemId = v3.commentsByFeedItemId
			local v4 = nil
			
			if CommentsByFeedItemId == nil then
				v4 = nil
			else
				local T = {}
				
				for i, Value in CommentsByFeedItemId do
					T[i] = Value
				end
				v4 = T
			end
			NextCursor = v3.nextCursor or NextCursor
			
			if p6 == nil then
				GetReactionsStoreModule(false).clear()
				GetShareCountsStoreModule(false).clear()
			end
			GetReactionsStoreModule(false).setBatchReactionCounts(v3.reactionsByMomentId or {})
			GetShareCountsStoreModule(false).setBatchShareCounts(v3.shareInfoByMomentId or {})
			local HydrateAvatarMomentFeedItemsModuleResult = {}
			local Callback1: (() -> ())? = nil
			local MomentId = nil
			local MomentId1 = nil
			
			if p6 == nil then
				local DeepLinkedMomentId = DeepLinkStore.getDeepLinkedMomentId(false)
				local DeepLinkedMomentTargetIdType = DeepLinkStore.getDeepLinkedMomentTargetIdType(false)
				
				if DeepLinkedMomentId ~= nil then
					local T = {}
					local Moment1 = nil
					
					for _, Moment2 in v3.moments do
						T[Moment2.momentId] = true
						
						if Moment1 == nil then
							local HasDeepLinkIdentity: boolean = hasDeepLinkIdentity(Moment2, DeepLinkedMomentId)
							if HasDeepLinkIdentity then
								Moment1 = Moment2
							end
						end
					end
					local Flag = false
					local Enabled = false
					local FeedItemId1 = nil
					
					if Moment1 ~= nil and ShouldShowMomentInFeedModule(Moment1) then
						table.insert(HydrateAvatarMomentFeedItemsModuleResult, { kind = "moment", moment = Moment1 })
						MomentId = Moment1.momentId
						Flag = true
						
						if FFlagMomentsCommentDeepLinks then
							FeedItemId1 = Moment1.recommendationMetadata.feedItemId
						end
					else
						local DeepLinkedMomentsForUnavailableDialog = loadDeepLinkedMomentsForUnavailableDialog(FetchDeepLinkedMoments, DeepLinkedMomentId, DeepLinkedMomentTargetIdType, DeepLinkFetchTimeoutSeconds)
						
						if DeepLinkedMomentsForUnavailableDialog ~= nil then
							local v5 = v4
							local CommentsByFeedItemId1 = DeepLinkedMomentsForUnavailableDialog.commentsByFeedItemId
							v4 = mergeCommentsByFeedItemId(v5, CommentsByFeedItemId1)
							if DeepLinkedMomentsForUnavailableDialog.reactionsByMomentId then
								GetReactionsStoreModule(false).setBatchReactionCounts(DeepLinkedMomentsForUnavailableDialog.reactionsByMomentId)
							end
							if DeepLinkedMomentsForUnavailableDialog.shareInfoByMomentId then
								GetShareCountsStoreModule(false).setBatchShareCounts(DeepLinkedMomentsForUnavailableDialog.shareInfoByMomentId)
							end
							for _, Moment3 in DeepLinkedMomentsForUnavailableDialog.moments do
								local HasDeepLinkIdentity: boolean = hasDeepLinkIdentity(Moment3, DeepLinkedMomentId)
								if ShouldShowMomentInFeedModule(Moment3) and HasDeepLinkIdentity then
									table.insert(HydrateAvatarMomentFeedItemsModuleResult, { kind = "moment", moment = Moment3 })
									Flag = true
									
									if FFlagMomentsCommentDeepLinks then
										FeedItemId1 = Moment3.recommendationMetadata.feedItemId
									end
								end
							end
							Enabled = not Flag
							
							if FFlagMomentsModeratedMomentPageModule and Enabled then
								table.insert(HydrateAvatarMomentFeedItemsModuleResult, (makeUnavailableMomentItem(DeepLinkedMomentId, DeepLinkedMomentsForUnavailableDialog.moments, v3.moments)))
							end
						end
					end
					if Flag or Enabled then
						local NoFFlagMomentsModeratedMomentPageModule: boolean = Enabled and not FFlagMomentsModeratedMomentPageModule
						local FeedItemId = FeedItemId1
						
						Callback1 = function()
							-- upvalues: DeepLinkStore (upval), DeepLinkedMomentId (copy), FFlagMomentsCommentDeepLinks (upval), FeedItemId (copy), NoFFlagMomentsModeratedMomentPageModule (copy), p5 (upval)
							if DeepLinkStore.getDeepLinkedMomentId(false) == DeepLinkedMomentId then
								DeepLinkStore.setDeepLinkedMomentId(nil)
								
								if FFlagMomentsCommentDeepLinks then
									DeepLinkStore.resolvePendingCommentsTarget(DeepLinkedMomentId, FeedItemId)
								end
								if NoFFlagMomentsModeratedMomentPageModule and p5.onDeepLinkedMomentUnavailable ~= nil then
									p5.onDeepLinkedMomentUnavailable()
								end
							end
						end
					end
				end
			end
			if FFlagMomentsComments then
				local CommentsStore1 = CommentsStore
				Callback1 = if CommentsStore1 == nil or (OwnerGeneration == nil or v4 == nil) then Callback1 else function()
					-- upvalues: Callback1 (copy), CommentsStore1 (copy), v4 (copy), OwnerGeneration (copy)
					if Callback1 ~= nil then
						Callback1()
					end
					CommentsStore1.upsertMomentComments(v4, OwnerGeneration)
				end
			end
			local HydrateAvatarMomentFeedItemsModuleResultEntry = HydrateAvatarMomentFeedItemsModuleResult[1]
			
			if FFlagMomentsOptimisticProfilePending and p6 == nil and HydrateAvatarMomentFeedItemsModuleResultEntry ~= nil then
				if HydrateAvatarMomentFeedItemsModuleResultEntry.kind == "moment" then
					MomentId1 = HydrateAvatarMomentFeedItemsModuleResultEntry.moment.momentId
				elseif HydrateAvatarMomentFeedItemsModuleResultEntry.kind == "unavailableMoment" then
					MomentId1 = HydrateAvatarMomentFeedItemsModuleResultEntry.targetId
				end
			end
			for _, Moment in v3.moments do
				Analytics.reportMomentsFeedItemsReceived(RecommendationSource.Trending)
				
				if MomentId == nil or Moment.momentId ~= MomentId then
					if ShouldShowMomentInFeedModule(Moment) then
						table.insert(HydrateAvatarMomentFeedItemsModuleResult, { kind = "moment", moment = Moment })
					else
						ReportUnavailableFeedItemModule(Moment, RecommendationSource.Trending)
					end
				end
			end
			if FFlagMomentsRenderAvatarPostsInFeed then
				if FFlagMomentsDeferAvatarPostsHydration then
					DeferAvatarMomentFeedItemsModule(HydrateAvatarMomentFeedItemsModuleResult, p5.postAssetStore or MomentsGetPostAssetStoreModule(false))
				else
					HydrateAvatarMomentFeedItemsModuleResult = HydrateAvatarMomentFeedItemsModule(HydrateAvatarMomentFeedItemsModuleResult, p5.postAssetStore or MomentsGetPostAssetStoreModule(false))
				end
			end
			return {
				items = HydrateAvatarMomentFeedItemsModuleResult,
				initialMomentId = MomentId1,
				nextCursor = v3.nextCursor,
				onAccepted = Callback1
			}
		end
	}
end