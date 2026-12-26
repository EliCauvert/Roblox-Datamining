-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.8ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local MomentsCommonModule = require(Parent.MomentsCommon)
local MomentsTypesModule = require(Parent.MomentsTypes)
local PromiseModule = require(Parent.Promise)
local SharedFlagsModule = require(Parent.SharedFlags)
local _ = require(Moments.Components.Feed)
local Analytics = MomentsCommonModule.Analytics
local RecommendationSource = MomentsCommonModule.Analytics.RecommendationSource
local MomentsGetMomentsUserStoreModule = require(Parent.DataHydration.MomentsGetMomentsUserStore)
local MomentsGetPostAssetStoreModule = require(Parent.DataHydration.MomentsGetPostAssetStore)
local _ = require(Parent.DataHydration.MomentsStoreTypes)
local CreatePendingFeedGetterModule = require(script.Parent.createPendingFeedGetter)
local FetchMomentsByIdsModule = require(script.Parent.fetchMomentsByIds)
local DeferAvatarMomentFeedItemsModule = require(script.Parent.deferAvatarMomentFeedItems)
local HydrateAvatarMomentFeedItemsModule = require(script.Parent.hydrateAvatarMomentFeedItems)
local ShouldShowMomentInFeedModule = require(script.Parent.shouldShowMomentInFeed)
local ReportUnavailableFeedItemModule = require(script.Parent.reportUnavailableFeedItem)
local GetReactionsStoreModule = require(Moments.Stores.GetReactionsStore)
local GetShareCountsStoreModule = require(Moments.Stores.GetShareCountsStore)
local GetDeletedMomentsStoreModule = require(Moments.Stores.GetDeletedMomentsStore)
local FFlagMomentsOptimisticProfilePending = SharedFlagsModule.FFlagMomentsOptimisticProfilePending
local FFlagMomentsRemoveDeletedFromProfile = SharedFlagsModule.FFlagMomentsRemoveDeletedFromProfile
local FFlagMomentsComments = SharedFlagsModule.FFlagMomentsComments
local FFlagProfileRenderAvatarMoments = SharedFlagsModule.FFlagProfileRenderAvatarMoments
local FFlagMomentsDeferAvatarPostsHydration = SharedFlagsModule.FFlagMomentsDeferAvatarPostsHydration
local FFlagMomentsStatsDeepLink = SharedFlagsModule.FFlagMomentsStatsDeepLink
local ShareLinkTargetIdType = MomentsTypesModule.Enums.ShareLinkTargetIdType
local MomentsGetMomentsCommentsStoreModule = if FFlagMomentsComments then require(Parent.DataHydration.MomentsGetMomentsCommentsStore) else nil

local function defaultFetchStatsMoment(p1)
	-- upvalues: PromiseModule (copy), FetchMomentsByIdsModule (copy), ShareLinkTargetIdType (copy)
	return PromiseModule.resolve():andThen(function()
		-- upvalues: FetchMomentsByIdsModule (upval), p1 (copy), ShareLinkTargetIdType (upval)
		return FetchMomentsByIdsModule({ p1 }, ShareLinkTargetIdType.FeedItemId)
	end)
end

local function loadStatsMoment(Callback, FeedItemId, StatsMomentFetchTimeoutSeconds)
	-- upvalues: PromiseModule (copy)
	local v1, v2 = PromiseModule.race({
		Callback(FeedItemId):catch(function()
			return nil
		end),
		(PromiseModule.delay(StatsMomentFetchTimeoutSeconds):andThen(function()
			return nil
		end))
	}):await()
	
	return if v1 and type(v2) == "table" then v2 else nil
end

local function mergeCommentsByFeedItemId(p1, List) --[[ Line: 104 | Recovered 1 call inlined by the compiler ]]
	if List == nil then
		return p1
	end
	local p2 = p1 or {}
	
	for i, Value in List do
		p2[i] = Value
	end
	return p2
end

local function findMomentForFeedItem(List, FeedItemId)
	for i, Value in List do
		if (Value.kind == "moment" or Value.kind == "avatarMoment") and Value.moment.recommendationMetadata.feedItemId == FeedItemId then
			return i, Value.moment.momentId
		end
	end
	return nil, nil
end

return function(CreatorId, p3)
	-- upvalues: MomentsGetMomentsUserStoreModule (copy), FFlagMomentsComments (copy), MomentsGetMomentsCommentsStoreModule (copy), FFlagProfileRenderAvatarMoments (copy), MomentsGetPostAssetStoreModule (copy), FFlagMomentsStatsDeepLink (copy), loadStatsMoment (copy), defaultFetchStatsMoment (copy), FFlagMomentsRemoveDeletedFromProfile (copy), FFlagMomentsOptimisticProfilePending (copy), GetDeletedMomentsStoreModule (copy), ShouldShowMomentInFeedModule (copy), FFlagMomentsDeferAvatarPostsHydration (copy), DeferAvatarMomentFeedItemsModule (copy), HydrateAvatarMomentFeedItemsModule (copy), GetReactionsStoreModule (copy), GetShareCountsStoreModule (copy), CreatePendingFeedGetterModule (copy), RecommendationSource (copy), Analytics (copy), ReportUnavailableFeedItemModule (copy), findMomentForFeedItem (copy), mergeCommentsByFeedItemId (copy)
	local p4 = p3 or {}
	local MomentsGetMomentsUserStoreModuleResult = if p4.userStore == nil then MomentsGetMomentsUserStoreModule(false) else p4.userStore
	local CommentsStore = nil
	
	if FFlagMomentsComments then
		CommentsStore = p4.commentsStore
		
		if CommentsStore == nil and MomentsGetMomentsCommentsStoreModule ~= nil then
			CommentsStore = MomentsGetMomentsCommentsStoreModule(false)
		end
	end
	local PostAssetStore = if FFlagProfileRenderAvatarMoments then p4.postAssetStore or MomentsGetPostAssetStoreModule(false) else nil
	local InitialIndex = p4.initialIndex
	local StatsFeedItemId = if FFlagMomentsStatsDeepLink then p4.statsFeedItemId else nil
	local MomentId = nil
	
	local function loadStatsFeedItem(FeedItemId)
		-- upvalues: loadStatsMoment (upval), p4 (copy), defaultFetchStatsMoment (upval), FFlagMomentsRemoveDeletedFromProfile (upval), FFlagMomentsOptimisticProfilePending (upval), GetDeletedMomentsStoreModule (upval), CreatorId (copy), ShouldShowMomentInFeedModule (upval), FFlagProfileRenderAvatarMoments (upval), PostAssetStore (copy), FFlagMomentsDeferAvatarPostsHydration (upval), DeferAvatarMomentFeedItemsModule (upval), HydrateAvatarMomentFeedItemsModule (upval), GetReactionsStoreModule (upval), GetShareCountsStoreModule (upval)
		local StatsMoment = loadStatsMoment(p4.fetchStatsMoment or defaultFetchStatsMoment, FeedItemId, p4.statsMomentFetchTimeoutSeconds or 20)
		
		if StatsMoment == nil then
			return nil, nil
		end
		local DeletedIds = if FFlagMomentsRemoveDeletedFromProfile or FFlagMomentsOptimisticProfilePending then GetDeletedMomentsStoreModule(false).getDeletedIds(false) else nil
		local MomentInfos = {}
		
		for _, Moment in StatsMoment.moments do
			if Moment.recommendationMetadata.feedItemId == FeedItemId and Moment.creatorId == CreatorId and ShouldShowMomentInFeedModule(Moment) and (DeletedIds == nil or table.find(DeletedIds, Moment.momentId) == nil) then
				table.insert(MomentInfos, { kind = "moment", moment = Moment })
				break
			end
		end
		if FFlagProfileRenderAvatarMoments and PostAssetStore ~= nil then
			if FFlagMomentsDeferAvatarPostsHydration then
				DeferAvatarMomentFeedItemsModule(MomentInfos, PostAssetStore)
			else
				MomentInfos = HydrateAvatarMomentFeedItemsModule(MomentInfos, PostAssetStore)
			end
		end
		local MomentInfo = MomentInfos[1]
		
		if MomentInfo == nil then
			return nil, nil
		else
			GetReactionsStoreModule(false).setBatchReactionCounts(StatsMoment.reactionsByMomentId or {})
			GetShareCountsStoreModule(false).setBatchShareCounts(StatsMoment.shareInfoByMomentId or {})
			
			return MomentInfo, StatsMoment.commentsByFeedItemId
		end
	end
	
	return {
		id = `profile:{CreatorId}`,
		initialMomentId = if FFlagMomentsOptimisticProfilePending then p4.initialMomentId else nil,
		getPendingItems = if FFlagMomentsOptimisticProfilePending then CreatePendingFeedGetterModule(CreatorId, MomentsGetMomentsUserStoreModuleResult) else nil,
		recommendationSource = RecommendationSource.Profile,
		fetchAsync = function(NextCursor)
			-- upvalues: CommentsStore (ref), FFlagMomentsStatsDeepLink (upval), StatsFeedItemId (ref), MomentId (ref), MomentsGetMomentsUserStoreModuleResult (copy), CreatorId (copy), FFlagProfileRenderAvatarMoments (upval), GetReactionsStoreModule (upval), GetShareCountsStoreModule (upval), FFlagMomentsRemoveDeletedFromProfile (upval), FFlagMomentsOptimisticProfilePending (upval), GetDeletedMomentsStoreModule (upval), Analytics (upval), RecommendationSource (upval), ShouldShowMomentInFeedModule (upval), ReportUnavailableFeedItemModule (upval), FFlagMomentsDeferAvatarPostsHydration (upval), PostAssetStore (copy), DeferAvatarMomentFeedItemsModule (upval), HydrateAvatarMomentFeedItemsModule (upval), InitialIndex (copy), findMomentForFeedItem (upval), loadStatsFeedItem (copy), FFlagMomentsComments (upval), p4 (copy), mergeCommentsByFeedItemId (upval)
			local OwnerGeneration = if CommentsStore == nil then nil else CommentsStore.getOwnerGeneration(false)
			local v1 = nil
			local List = {}
			local NextCursor1 = NextCursor
			local NoNextCursor = NextCursor == nil
			local StatsFeedItemId1 = if FFlagMomentsStatsDeepLink and NoNextCursor then StatsFeedItemId else nil
			local InitialMomentId = nil
			
			if FFlagMomentsStatsDeepLink and NoNextCursor then
				MomentId = nil
			end
			repeat
				local v2, v3 = MomentsGetMomentsUserStoreModuleResult.getUserMoments(CreatorId, NextCursor1):await()
				if not v2 then
					error(v3)
				end
				local T = if FFlagProfileRenderAvatarMoments then {} else nil
				
				if v3.commentsByFeedItemId ~= nil then
					v1 = v1 or {}
					
					for i, Value in v3.commentsByFeedItemId do
						v1[i] = Value
					end
				end
				GetReactionsStoreModule(false).setBatchReactionCounts(v3.reactionsByMomentId or {})
				GetShareCountsStoreModule(false).setBatchShareCounts(v3.shareInfoByMomentId or {})
				local DeletedIds = if FFlagMomentsRemoveDeletedFromProfile or FFlagMomentsOptimisticProfilePending then GetDeletedMomentsStoreModule(false).getDeletedIds(false) else nil
				
				for _, Moment in v3.moments do
					Analytics.reportMomentsFeedItemsReceived(RecommendationSource.Profile)
					
					if not FFlagMomentsStatsDeepLink or MomentId == nil or Moment.momentId ~= MomentId then
						local HasFoundIndex: boolean = DeletedIds ~= nil and table.find(DeletedIds, Moment.momentId) ~= nil
						local ShouldShowMomentInFeedModule1 = ShouldShowMomentInFeedModule(Moment)
						
						if not HasFoundIndex and ShouldShowMomentInFeedModule1 then
							table.insert(if T == nil then List else T, { kind = "moment", moment = Moment })
						elseif HasFoundIndex then
							Analytics.reportMomentsFeedItemFiltered("deleted", RecommendationSource.Profile)
						else
							ReportUnavailableFeedItemModule(Moment, RecommendationSource.Profile)
						end
					end
				end
				if FFlagProfileRenderAvatarMoments and T ~= nil then
					if FFlagMomentsDeferAvatarPostsHydration then
						if PostAssetStore ~= nil then
							DeferAvatarMomentFeedItemsModule(T, PostAssetStore)
						end
					elseif PostAssetStore ~= nil then
						T = HydrateAvatarMomentFeedItemsModule(T, PostAssetStore)
					end
					for _, Value1 in T do
						table.insert(List, Value1)
					end
				end
				NextCursor1 = v3.nextCursor
			until not NoNextCursor or (InitialIndex == nil or (#List >= InitialIndex or NextCursor1 == nil))
			if FFlagMomentsStatsDeepLink and StatsFeedItemId1 ~= nil then
				local MomentForFeedItem
				MomentForFeedItem, InitialMomentId = findMomentForFeedItem(List, StatsFeedItemId1)
				local Removed = nil
				
				if MomentForFeedItem == nil then
					local StatsFeedItem2
					Removed, StatsFeedItem2 = loadStatsFeedItem(StatsFeedItemId1)
					
					if Removed ~= nil then
						local _
						_, InitialMomentId = findMomentForFeedItem({ Removed }, StatsFeedItemId1)
						local v4 = v1
						v1 = mergeCommentsByFeedItemId(v4, StatsFeedItem2)
					end
				else
					Removed = table.remove(List, MomentForFeedItem)
				end
				if Removed ~= nil and InitialMomentId ~= nil then
					table.insert(List, 1, Removed)
					MomentId = InitialMomentId
				end
				StatsFeedItemId = nil
			end
			local OnAccepted: (() -> ())? = nil
			
			if FFlagMomentsComments and CommentsStore ~= nil and OwnerGeneration ~= nil and v1 ~= nil then
				local CommentsStore1 = CommentsStore
				local v5 = v1
				
				OnAccepted = function()
					-- upvalues: CommentsStore1 (copy), v5 (copy), OwnerGeneration (copy)
					CommentsStore1.upsertMomentComments(v5, OwnerGeneration)
				end
			end
			if FFlagMomentsStatsDeepLink and (StatsFeedItemId1 ~= nil and InitialMomentId == nil) then
				local OnStatsTargetUnavailableFunction = p4.onStatsTargetUnavailable
				local Callback = OnAccepted
				
				OnAccepted = function()
					-- upvalues: Callback (copy), OnStatsTargetUnavailableFunction (copy)
					if Callback ~= nil then
						Callback()
					end
					if OnStatsTargetUnavailableFunction ~= nil then
						OnStatsTargetUnavailableFunction()
					end
				end
			end
			return {
				items = List,
				initialMomentId = InitialMomentId,
				nextCursor = NextCursor1,
				onAccepted = OnAccepted
			}
		end
	}
end