-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local MomentsCommonModule = require(Parent.MomentsCommon)
local _ = require(Parent.MomentsTypes)
local SharedFlagsModule = require(Parent.SharedFlags)
local _ = require(Moments.Components.Feed)
local Analytics = MomentsCommonModule.Analytics
local RecommendationSource = MomentsCommonModule.Analytics.RecommendationSource
local MomentsGetMomentsFollowingStoreModule = require(Parent.DataHydration.MomentsGetMomentsFollowingStore)
local MomentsGetPostAssetStoreModule = require(Parent.DataHydration.MomentsGetPostAssetStore)
local _ = require(Parent.DataHydration.MomentsStoreTypes)
local DeferAvatarMomentFeedItemsModule = require(script.Parent.deferAvatarMomentFeedItems)
local HydrateAvatarMomentFeedItemsModule = require(script.Parent.hydrateAvatarMomentFeedItems)
local ShouldShowMomentInFeedModule = require(script.Parent.shouldShowMomentInFeed)
local ReportUnavailableFeedItemModule = require(script.Parent.reportUnavailableFeedItem)
local GetReactionsStoreModule = require(Moments.Stores.GetReactionsStore)
local GetShareCountsStoreModule = require(Moments.Stores.GetShareCountsStore)
local FFlagMomentsComments = SharedFlagsModule.FFlagMomentsComments
local FFlagMomentsRenderAvatarPostsInFeed = SharedFlagsModule.FFlagMomentsRenderAvatarPostsInFeed
local FFlagMomentsDeferAvatarPostsHydration = SharedFlagsModule.FFlagMomentsDeferAvatarPostsHydration
local MomentsGetMomentsCommentsStoreModule = if FFlagMomentsComments then require(Parent.DataHydration.MomentsGetMomentsCommentsStore) else nil

return function(p1)
	-- upvalues: MomentsGetMomentsFollowingStoreModule (copy), FFlagMomentsComments (copy), MomentsGetMomentsCommentsStoreModule (copy), RecommendationSource (copy), GetReactionsStoreModule (copy), GetShareCountsStoreModule (copy), Analytics (copy), ShouldShowMomentInFeedModule (copy), ReportUnavailableFeedItemModule (copy), FFlagMomentsRenderAvatarPostsInFeed (copy), FFlagMomentsDeferAvatarPostsHydration (copy), DeferAvatarMomentFeedItemsModule (copy), MomentsGetPostAssetStoreModule (copy), HydrateAvatarMomentFeedItemsModule (copy)
	local p2 = p1 or {}
	local MomentsGetMomentsFollowingStoreModuleResult = if p2.followingStore == nil then MomentsGetMomentsFollowingStoreModule(false) else p2.followingStore
	local CommentsStore = nil
	
	if FFlagMomentsComments then
		CommentsStore = p2.commentsStore
		
		if CommentsStore == nil and MomentsGetMomentsCommentsStoreModule ~= nil then
			CommentsStore = MomentsGetMomentsCommentsStoreModule(false)
		end
	end
	return {
		id = "following",
		endsWithCaughtUp = true,
		recommendationSource = RecommendationSource.Following,
		fetchAsync = function(p3)
			-- upvalues: CommentsStore (ref), MomentsGetMomentsFollowingStoreModuleResult (copy), GetReactionsStoreModule (upval), GetShareCountsStoreModule (upval), Analytics (upval), RecommendationSource (upval), ShouldShowMomentInFeedModule (upval), ReportUnavailableFeedItemModule (upval), FFlagMomentsRenderAvatarPostsInFeed (upval), FFlagMomentsDeferAvatarPostsHydration (upval), DeferAvatarMomentFeedItemsModule (upval), p2 (copy), MomentsGetPostAssetStoreModule (upval), HydrateAvatarMomentFeedItemsModule (upval), FFlagMomentsComments (upval)
			local OwnerGeneration = if CommentsStore == nil then nil else CommentsStore.getOwnerGeneration(false)
			local v1, v2 = MomentsGetMomentsFollowingStoreModuleResult.getFollowing(p3):await()
			
			if not v1 then
				error(v2)
			end
			GetReactionsStoreModule(false).setBatchReactionCounts(v2.reactionsByMomentId or {})
			GetShareCountsStoreModule(false).setBatchShareCounts(v2.shareInfoByMomentId or {})
			local Items = {}
			
			for _, Moment in v2.moments do
				Analytics.reportMomentsFeedItemsReceived(RecommendationSource.Following)
				
				if ShouldShowMomentInFeedModule(Moment) then
					table.insert(Items, { kind = "moment", moment = Moment })
				else
					ReportUnavailableFeedItemModule(Moment, RecommendationSource.Following)
				end
			end
			if FFlagMomentsRenderAvatarPostsInFeed then
				if FFlagMomentsDeferAvatarPostsHydration then
					DeferAvatarMomentFeedItemsModule(Items, p2.postAssetStore or MomentsGetPostAssetStoreModule(false))
				else
					Items = HydrateAvatarMomentFeedItemsModule(Items, p2.postAssetStore or MomentsGetPostAssetStoreModule(false))
				end
			end
			local OnAccepted: (() -> ())? = nil
			local CommentsByFeedItemId = v2.commentsByFeedItemId
			
			if FFlagMomentsComments and CommentsStore ~= nil and OwnerGeneration ~= nil and CommentsByFeedItemId ~= nil then
				local CommentsStore1 = CommentsStore
				
				OnAccepted = function()
					-- upvalues: CommentsStore1 (copy), CommentsByFeedItemId (copy), OwnerGeneration (copy)
					CommentsStore1.upsertMomentComments(CommentsByFeedItemId, OwnerGeneration)
				end
			end
			return {
				items = Items,
				nextCursor = v2.nextCursor,
				onAccepted = OnAccepted
			}
		end
	}
end