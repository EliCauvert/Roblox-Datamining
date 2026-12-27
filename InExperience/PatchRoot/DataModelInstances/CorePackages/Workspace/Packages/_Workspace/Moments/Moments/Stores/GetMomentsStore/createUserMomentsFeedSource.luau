local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local MomentsCommonModule = require(Parent.MomentsCommon)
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
local ShareLinkTargetIdType = require(Parent.MomentsTypes).Enums.ShareLinkTargetIdType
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

local function _(p1, List)
	if List == nil then
		return p1
	end
	local P3 = p1 or {}
	for i, value in List do
		P3[i] = value
	end
	return P3
end

local function findMomentForFeedItem(List, FeedItemId)
	for i, value in List do
		if (value.kind == "moment" or value.kind == "avatarMoment") and value.moment.recommendationMetadata.feedItemId == FeedItemId then
			return i, value.moment.momentId
		end
	end
	return nil, nil
end

return function(CreatorId, p2)
	-- upvalues: MomentsGetMomentsUserStoreModule (copy), FFlagMomentsComments (copy), MomentsGetMomentsCommentsStoreModule (copy), FFlagProfileRenderAvatarMoments (copy), MomentsGetPostAssetStoreModule (copy), FFlagMomentsStatsDeepLink (copy), loadStatsMoment (copy), defaultFetchStatsMoment (copy), FFlagMomentsRemoveDeletedFromProfile (copy), FFlagMomentsOptimisticProfilePending (copy), GetDeletedMomentsStoreModule (copy), ShouldShowMomentInFeedModule (copy), FFlagMomentsDeferAvatarPostsHydration (copy), DeferAvatarMomentFeedItemsModule (copy), HydrateAvatarMomentFeedItemsModule (copy), GetReactionsStoreModule (copy), GetShareCountsStoreModule (copy), CreatePendingFeedGetterModule (copy), RecommendationSource (copy), Analytics (copy), ReportUnavailableFeedItemModule (copy), findMomentForFeedItem (copy)
	local P8 = p2 or {}
	local MomentsGetMomentsUserStoreModuleResult = if P8.userStore == nil then MomentsGetMomentsUserStoreModule(false) else P8.userStore
	local CommentsStore = nil
	
	if FFlagMomentsComments then
		CommentsStore = P8.commentsStore
		
		if CommentsStore == nil and MomentsGetMomentsCommentsStoreModule ~= nil then
			CommentsStore = MomentsGetMomentsCommentsStoreModule(false)
		end
	end
	local PostAssetStore = if FFlagProfileRenderAvatarMoments then P8.postAssetStore or MomentsGetPostAssetStoreModule(false) else nil
	local InitialIndex = P8.initialIndex
	local StatsFeedItemId = if FFlagMomentsStatsDeepLink then P8.statsFeedItemId else nil
	local MomentId = nil
	
	local function loadStatsFeedItem(FeedItemId)
		-- upvalues: loadStatsMoment (upval), P8 (copy), defaultFetchStatsMoment (upval), FFlagMomentsRemoveDeletedFromProfile (upval), FFlagMomentsOptimisticProfilePending (upval), GetDeletedMomentsStoreModule (upval), CreatorId (copy), ShouldShowMomentInFeedModule (upval), FFlagProfileRenderAvatarMoments (upval), PostAssetStore (copy), FFlagMomentsDeferAvatarPostsHydration (upval), DeferAvatarMomentFeedItemsModule (upval), HydrateAvatarMomentFeedItemsModule (upval), GetReactionsStoreModule (upval), GetShareCountsStoreModule (upval)
		local StatsMoment = loadStatsMoment(P8.fetchStatsMoment or defaultFetchStatsMoment, FeedItemId, P8.statsMomentFetchTimeoutSeconds or 20)
		
		if StatsMoment == nil then
			return nil, nil
		end
		local DeletedIds = if FFlagMomentsRemoveDeletedFromProfile or FFlagMomentsOptimisticProfilePending then GetDeletedMomentsStoreModule(false).getDeletedIds(false) else nil
		local List = {}
		
		for _, moment in StatsMoment.moments do
			if moment.recommendationMetadata.feedItemId == FeedItemId and moment.creatorId == CreatorId and ShouldShowMomentInFeedModule(moment) and (DeletedIds == nil or table.find(DeletedIds, moment.momentId) == nil) then
				table.insert(List, { kind = "moment", moment = moment })
				break
			end
		end
		if FFlagProfileRenderAvatarMoments and PostAssetStore ~= nil then
			if FFlagMomentsDeferAvatarPostsHydration then
				DeferAvatarMomentFeedItemsModule(List, PostAssetStore)
			else
				List = HydrateAvatarMomentFeedItemsModule(List, PostAssetStore)
			end
		end
		local Entry = List[1]
		
		if Entry == nil then
			return nil, nil
		else
			GetReactionsStoreModule(false).setBatchReactionCounts(StatsMoment.reactionsByMomentId or {})
			GetShareCountsStoreModule(false).setBatchShareCounts(StatsMoment.shareInfoByMomentId or {})
			
			return Entry, StatsMoment.commentsByFeedItemId
		end
	end
	
	return {
		id = `profile:{CreatorId}`,
		initialMomentId = if FFlagMomentsOptimisticProfilePending then P8.initialMomentId else nil,
		getPendingItems = if FFlagMomentsOptimisticProfilePending then CreatePendingFeedGetterModule(CreatorId, MomentsGetMomentsUserStoreModuleResult) else nil,
		recommendationSource = RecommendationSource.Profile,
		fetchAsync = function(NextCursor)
			-- upvalues: CommentsStore (ref), FFlagMomentsStatsDeepLink (upval), StatsFeedItemId (ref), MomentId (ref), MomentsGetMomentsUserStoreModuleResult (copy), CreatorId (copy), FFlagProfileRenderAvatarMoments (upval), GetReactionsStoreModule (upval), GetShareCountsStoreModule (upval), FFlagMomentsRemoveDeletedFromProfile (upval), FFlagMomentsOptimisticProfilePending (upval), GetDeletedMomentsStoreModule (upval), Analytics (upval), RecommendationSource (upval), ShouldShowMomentInFeedModule (upval), ReportUnavailableFeedItemModule (upval), FFlagMomentsDeferAvatarPostsHydration (upval), PostAssetStore (copy), DeferAvatarMomentFeedItemsModule (upval), HydrateAvatarMomentFeedItemsModule (upval), InitialIndex (copy), findMomentForFeedItem (upval), loadStatsFeedItem (copy), FFlagMomentsComments (upval), P8 (copy)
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
					
					for i, value in v3.commentsByFeedItemId do
						v1[i] = value
					end
				end
				GetReactionsStoreModule(false).setBatchReactionCounts(v3.reactionsByMomentId or {})
				GetShareCountsStoreModule(false).setBatchShareCounts(v3.shareInfoByMomentId or {})
				local DeletedIds = if FFlagMomentsRemoveDeletedFromProfile or FFlagMomentsOptimisticProfilePending then GetDeletedMomentsStoreModule(false).getDeletedIds(false) else nil
				for _, moment in v3.moments do
					Analytics.reportMomentsFeedItemsReceived(RecommendationSource.Profile)
					
					if not FFlagMomentsStatsDeepLink or MomentId == nil or moment.momentId ~= MomentId then
						local HasFoundIndex: boolean = DeletedIds ~= nil and table.find(DeletedIds, moment.momentId) ~= nil
						local ShouldShowMomentInFeedModule1 = ShouldShowMomentInFeedModule(moment)
						
						if not HasFoundIndex and ShouldShowMomentInFeedModule1 then
							table.insert(if T == nil then List else T, { kind = "moment", moment = moment })
						elseif HasFoundIndex then
							Analytics.reportMomentsFeedItemFiltered("deleted", RecommendationSource.Profile)
						else
							ReportUnavailableFeedItemModule(moment, RecommendationSource.Profile)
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
					for _, value1 in T do
						table.insert(List, value1)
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
						
						if StatsFeedItem2 == nil then
							v1 = v4
						else
							local v5 = v4 or {}
							for i1, value2 in StatsFeedItem2 do
								v5[i1] = value2
							end
							v1 = v5
						end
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
			local Callback: (() -> ())? = nil
			
			if FFlagMomentsComments and CommentsStore ~= nil and OwnerGeneration ~= nil and v1 ~= nil then
				local CommentsStore1 = CommentsStore
				
				Callback = function()
					-- upvalues: CommentsStore1 (copy), v1 (copy), OwnerGeneration (copy)
					CommentsStore1.upsertMomentComments(v1, OwnerGeneration)
				end
			end
			if FFlagMomentsStatsDeepLink and (StatsFeedItemId1 ~= nil and InitialMomentId == nil) then
				local OnStatsTargetUnavailableFunction = P8.onStatsTargetUnavailable
				
				Callback = function()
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
				onAccepted = Callback
			}
		end
	}
end