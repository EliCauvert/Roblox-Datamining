-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.1ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local _ = require(Parent.MomentsCommon)
local _ = require(Parent.DataHydration.MomentsStoreTypes)
local _ = require(Parent.MomentsTypes)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagMomentsOptimisticProfilePending = SharedFlagsModule.FFlagMomentsOptimisticProfilePending
local FFlagMomentsRenderAvatarPostsInFeed = SharedFlagsModule.FFlagMomentsRenderAvatarPostsInFeed
local FFlagMomentsCommentsListCountRefresh = SharedFlagsModule.FFlagMomentsCommentsListCountRefresh
local SignalsModule = require(Parent.Signals)
local GetReactionsStoreModule = require(Moments.Stores.GetReactionsStore)
local GetShareCountsStoreModule = require(Moments.Stores.GetShareCountsStore)
local _ = require(Moments.Analytics.RecommendationContentType)
local _ = require(Moments.Stores.GetReactionsStore.createReactionsStore)
local _ = require(Moments.Stores.GetShareCountsStore.createShareCountsStore)
local ReactionActionModule = require(Moments.Enums.ReactionAction)
local FFlagMomentsReactToFeedItemV2Module = require(Moments.Flags.FFlagMomentsReactToFeedItemV2)
local FFlagMomentsHideZeroCommentCountModule = require(Moments.Flags.FFlagMomentsHideZeroCommentCount)
local MomentsGetMomentsCommentsStoreModule = if SharedFlagsModule.FFlagMomentsComments then require(Parent.DataHydration.MomentsGetMomentsCommentsStore) else nil
local CreateSignalFunction = SignalsModule.createSignal
local Signal = if FFlagMomentsCommentsListCountRefresh then CreateSignalFunction(nil) else nil
local CreateComputedFunction = SignalsModule.createComputed

return function(p1, p2)
	-- upvalues: CreateSignalFunction (copy), GetReactionsStoreModule (copy), GetShareCountsStoreModule (copy), FFlagMomentsRenderAvatarPostsInFeed (copy), MomentsGetMomentsCommentsStoreModule (copy), CreateComputedFunction (copy), FFlagMomentsCommentsListCountRefresh (copy), Signal (copy), FFlagMomentsHideZeroCommentCountModule (copy), FFlagMomentsOptimisticProfilePending (copy), FFlagMomentsReactToFeedItemV2Module (copy), ReactionActionModule (copy)
	local Signal1 = CreateSignalFunction(p1)
	local MomentId = p1.momentId
	local p3 = p2 or {}
	local ReactionsStoreModule = if p3.reactionsStore == nil then GetReactionsStoreModule(false) else p3.reactionsStore
	local ShareCountsStoreModule = if p3.shareCountsStore == nil then GetShareCountsStoreModule(false) else p3.shareCountsStore
	local IsExperience: boolean = p1.kind == "experience" or FFlagMomentsRenderAvatarPostsInFeed and p1.kind == "avatar"
	local Signal2, Signal2_1 = CreateSignalFunction(if p1.kind == "experience" then p1.commentCount elseif FFlagMomentsRenderAvatarPostsInFeed and p1.kind == "avatar" then p1.commentCount else nil)
	local GetCommentCountIsCapped = nil
	local MomentsGetMomentsCommentsStoreModuleResult = if p3.commentsStore == nil then if MomentsGetMomentsCommentsStoreModule == nil then nil else MomentsGetMomentsCommentsStoreModule(false) else p3.commentsStore
	local FeedItemId = p1.feedItemId
	
	if MomentsGetMomentsCommentsStoreModuleResult ~= nil and IsExperience and FeedItemId ~= nil and FeedItemId ~= "" then
		local Callback = Signal2
		local DataFunction = MomentsGetMomentsCommentsStoreModuleResult.getCachedMomentComments(FeedItemId).data
		Signal2 = CreateComputedFunction(function(p4)
			-- upvalues: DataFunction (copy), Callback (copy)
			local DataResult = DataFunction(p4)
			
			if DataResult == nil or DataResult.count == nil then
				return Callback(p4)
			else
				return DataResult.count
			end
		end)
		
		if FFlagMomentsCommentsListCountRefresh then
			GetCommentCountIsCapped = CreateComputedFunction(function(p4)
				-- upvalues: DataFunction (copy)
				local DataResult = DataFunction(p4)
				
				return if DataResult == nil or DataResult.count == nil then nil else DataResult.countIsCapped == true
			end)
		end
	end
	if FFlagMomentsCommentsListCountRefresh and GetCommentCountIsCapped == nil then
		GetCommentCountIsCapped = Signal
	end
	if FFlagMomentsHideZeroCommentCountModule then
		local Callback1 = Signal2
		Signal2 = CreateComputedFunction(function(p4)
			-- upvalues: Callback1 (copy)
			local CallbackResult: number = Callback1(p4)
			
			return if CallbackResult == nil or not (CallbackResult > 0) then nil else CallbackResult
		end)
	end
	local Signal3, Signal2_2 = CreateSignalFunction(p1.isModerated == true)
	local UserReactionForMoment = ReactionsStoreModule.getUserReactionForMoment(MomentId)
	local Computed = CreateComputedFunction(function(p4): boolean
		-- upvalues: UserReactionForMoment (copy)
		return UserReactionForMoment(p4) ~= nil
	end)
	local TotalReactionCountForMoment = ReactionsStoreModule.getTotalReactionCountForMoment(MomentId)
	local Computed1 = CreateComputedFunction(function(p4)
		-- upvalues: TotalReactionCountForMoment (copy)
		local TalReactionCountForMoment: number = TotalReactionCountForMoment(p4)
		
		return if TalReactionCountForMoment > 0 then TalReactionCountForMoment else nil
	end)
	local IndividualReactionCountsForMoment = ReactionsStoreModule.getIndividualReactionCountsForMoment(MomentId)
	local ShareInfo = ShareCountsStoreModule.getShareInfo(MomentId)
	local Computed2 = CreateComputedFunction(function(p4)
		-- upvalues: ShareInfo (copy)
		local ShareCount: number = ShareInfo(p4).shareCount
		
		return if ShareCount > 0 then ShareCount else nil
	end)
	
	local function setShareCount(p4)
		-- upvalues: ShareInfo (copy), ShareCountsStoreModule (copy), MomentId (copy)
		ShareCountsStoreModule.setShareCount(MomentId, p4 or 0, ShareInfo(false).hasShared)
	end
	
	local function commitReaction(ReactionType)
		-- upvalues: FFlagMomentsOptimisticProfilePending (upval), p1 (copy), ReactionsStoreModule (copy), MomentId (copy)
		if FFlagMomentsOptimisticProfilePending and p1.isPending then return end
		local ReactToFeedItemResult = ReactionsStoreModule.reactToFeedItem({
			entityType = "userCreatedMoment",
			feedItemId = p1.feedItemId or MomentId,
			entityId = MomentId,
			reactionType = ReactionType,
			feedSessionId = p1.feedSessionId
		})
		
		if type(ReactToFeedItemResult) == "table" and ReactToFeedItemResult.catch ~= nil then
			ReactToFeedItemResult:catch(function() end)
		end
	end
	
	local function clearReaction()
		-- upvalues: FFlagMomentsOptimisticProfilePending (upval), p1 (copy), FFlagMomentsReactToFeedItemV2Module (upval), UserReactionForMoment (copy), ReactionsStoreModule (copy), MomentId (copy), ReactionActionModule (upval)
		if FFlagMomentsOptimisticProfilePending and p1.isPending then return end
		if FFlagMomentsReactToFeedItemV2Module then
			local UserReactionForMomentResult = UserReactionForMoment(false)
			
			if UserReactionForMomentResult ~= nil then
				local RemoveFeedItemReactionResult = ReactionsStoreModule.removeFeedItemReaction({
					entityType = "userCreatedMoment",
					feedItemId = p1.feedItemId or MomentId,
					entityId = MomentId,
					reactionType = UserReactionForMomentResult,
					feedSessionId = p1.feedSessionId
				})
				
				if type(RemoveFeedItemReactionResult) == "table" and RemoveFeedItemReactionResult.catch ~= nil then
					RemoveFeedItemReactionResult:catch(function() end)
				end
				return
			end
		end
		ReactionsStoreModule.updateReaction({
			action = ReactionActionModule.Unreact,
			momentId = MomentId
		})
	end
	
	local Signal4, Signal2_3 = CreateSignalFunction(nil)
	local Computed3 = CreateComputedFunction(function(p4): boolean
		-- upvalues: Signal4 (copy)
		return Signal4(p4) ~= nil
	end)
	local Signal5, Signal2_4 = CreateSignalFunction(false)
	
	return {
		getData = Signal1,
		getReactionCount = Computed1,
		getIndividualReactionCounts = IndividualReactionCountsForMoment,
		getCommentCount = Signal2,
		getCommentCountIsCapped = GetCommentCountIsCapped,
		setCommentCount = Signal2_1,
		getShareCount = Computed2,
		setShareCount = setShareCount,
		getSelectedReaction = UserReactionForMoment,
		getIsReacted = Computed,
		commitReaction = commitReaction,
		clearReaction = clearReaction,
		getIsModerated = Signal3,
		setIsModerated = Signal2_2,
		getIsScrubbing = Computed3,
		getScrubPosition = Signal4,
		setScrubPosition = Signal2_3,
		getIsReactionPickerOpen = Signal5,
		setReactionPickerOpen = Signal2_4
	}
end