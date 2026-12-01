local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local _ = require(Parent.MomentsTypes)
local GetModeratedItemsStoreModule = require(Moments.Stores.GetModeratedItemsStore)
local GetDeletedMomentsStoreModule = require(Moments.Stores.GetDeletedMomentsStore)
local MomentsGetMomentsCommentsStoreModule = if require(Parent.SharedFlags).FFlagMomentsComments then require(Parent.DataHydration.MomentsGetMomentsCommentsStore) else nil
local MomentsCreateSearchStoreModule = require(Parent.DataHydration.MomentsCreateSearchStore)
local _ = require(script.Parent.MomentSearchProvider)
local GetReactionsStoreModule = require(Moments.Stores.GetReactionsStore)
local GetShareCountsStoreModule = require(Moments.Stores.GetShareCountsStore)
local ShouldShowMomentInFeedModule = require(Moments.Stores.GetMomentsStore.shouldShowMomentInFeed)

return function(p1)
	-- upvalues: MomentsCreateSearchStoreModule (copy), MomentsGetMomentsCommentsStoreModule (copy), ShouldShowMomentInFeedModule (copy), GetModeratedItemsStoreModule (copy), GetDeletedMomentsStoreModule (copy), GetReactionsStoreModule (copy), GetShareCountsStoreModule (copy)
	local P0 = p1 or MomentsCreateSearchStoreModule()
	local MomentsGetMomentsCommentsStoreModuleResult = if MomentsGetMomentsCommentsStoreModule then MomentsGetMomentsCommentsStoreModule(false) else nil
	
	local function isEligible(Moment): boolean
		-- upvalues: ShouldShowMomentInFeedModule (upval), GetModeratedItemsStoreModule (upval), GetDeletedMomentsStoreModule (upval)
		return ShouldShowMomentInFeedModule(Moment) and (not GetModeratedItemsStoreModule(false).getIsModerated(Moment.momentId)(false) and (table.find(GetDeletedMomentsStoreModule(false).getDeletedIds(false), Moment.momentId) == nil and not (Moment.postAsset ~= nil and Moment.postAsset.isAvatar == true)))
	end
	
	return {
		searchAsync = function(p2, p3)
			-- upvalues: MomentsGetMomentsCommentsStoreModuleResult (copy), P0 (copy), GetReactionsStoreModule (upval), GetShareCountsStoreModule (upval), isEligible (copy)
			local OwnerGeneration = if MomentsGetMomentsCommentsStoreModuleResult then MomentsGetMomentsCommentsStoreModuleResult.getOwnerGeneration(false) else nil
			local SearchAsyncResult = P0.searchAsync(p2, p3)
			
			if MomentsGetMomentsCommentsStoreModuleResult and OwnerGeneration ~= nil and SearchAsyncResult.commentsByFeedItemId then
				MomentsGetMomentsCommentsStoreModuleResult.upsertMomentComments(SearchAsyncResult.commentsByFeedItemId, OwnerGeneration)
			end
			GetReactionsStoreModule(false).setBatchReactionCounts(SearchAsyncResult.reactionsByMomentId or {})
			GetShareCountsStoreModule(false).setBatchShareCounts(SearchAsyncResult.shareInfoByMomentId or {})
			local MomentIds = {}
			
			for _, moment in SearchAsyncResult.moments do
				if isEligible(moment) then
					table.insert(MomentIds, moment.momentId)
				end
			end
			return {
				momentIds = MomentIds,
				nextCursor = SearchAsyncResult.nextCursor,
				reset = SearchAsyncResult.reset
			}
		end,
		getMoment = function(p4)
			-- upvalues: P0 (copy), isEligible (copy)
			local Moment = P0.getMoment(p4)
			
			return if Moment == nil or not isEligible(Moment) then nil else Moment
		end,
		getReactionCount = function(p4)
			-- upvalues: GetReactionsStoreModule (upval)
			return GetReactionsStoreModule(false).getTotalReactionCountForMoment(p4)(false)
		end,
		recommendedMomentIds = {},
		suggestedQueries = {},
		dispose = P0.dispose
	}
end