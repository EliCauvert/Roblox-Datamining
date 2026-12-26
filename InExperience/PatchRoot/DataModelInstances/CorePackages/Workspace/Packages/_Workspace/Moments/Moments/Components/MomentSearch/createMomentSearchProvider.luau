-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.5ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Players = game:GetService("Players")
local SharedFlagsModule = require(Parent.SharedFlags)
local _ = require(Parent.MomentsTypes)
local DataHydrationUtilsModule = require(Parent.DataHydration.DataHydrationUtils)
local GetModeratedItemsStoreModule = require(Moments.Stores.GetModeratedItemsStore)
local GetDeletedMomentsStoreModule = require(Moments.Stores.GetDeletedMomentsStore)
local GetMomentsStoreModule = require(Moments.Stores.GetMomentsStore)
local MomentsGetMomentsCommentsStoreModule = if SharedFlagsModule.FFlagMomentsComments then require(Parent.DataHydration.MomentsGetMomentsCommentsStore) else nil
local MomentsCreateSearchStoreModule = require(Parent.DataHydration.MomentsCreateSearchStore)
local MomentsGetMomentsTrendingStoreModule = require(Parent.DataHydration.MomentsGetMomentsTrendingStore)
local _ = require(Parent.DataHydration.MomentsStoreTypes)
local _ = require(script.Parent.MomentSearchProvider)
local GetReactionsStoreModule = require(Moments.Stores.GetReactionsStore)
local GetShareCountsStoreModule = require(Moments.Stores.GetShareCountsStore)
local ShouldShowMomentInFeedModule = require(Moments.Stores.GetMomentsStore.shouldShowMomentInFeed)

return function(Store)
	-- upvalues: MomentsCreateSearchStoreModule (copy), MomentsGetMomentsTrendingStoreModule (copy), GetMomentsStoreModule (copy), MomentsGetMomentsCommentsStoreModule (copy), DataHydrationUtilsModule (copy), ShouldShowMomentInFeedModule (copy), GetModeratedItemsStoreModule (copy), GetDeletedMomentsStoreModule (copy), GetReactionsStoreModule (copy), GetShareCountsStoreModule (copy), Players (copy), SharedFlagsModule (copy)
	local Data = if typeof(Store) == "table" then if typeof(Store.searchAsync) == "function" then { store = Store } else Store else {}
	local Store1 = Data.store or MomentsCreateSearchStoreModule()
	local TrendingStore = Data.trendingStore or MomentsGetMomentsTrendingStoreModule(false)
	local GetSessionId = Data.getSessionId or function()
		-- upvalues: GetMomentsStoreModule (upval)
		return GetMomentsStoreModule().getMomentsSessionId(false)
	end
	local MomentsGetMomentsCommentsStoreModuleResult = if MomentsGetMomentsCommentsStoreModule then MomentsGetMomentsCommentsStoreModule(false) else nil
	local T = {}
	local Count = 0
	local Flag = false
	
	local function clearRecommendations()
		-- upvalues: T (ref), Count (ref)
		T = {}
		Count += 1
	end
	
	local ObserveLocalPlayerUserIdResult = DataHydrationUtilsModule.observeLocalPlayerUserId(function()
		-- upvalues: T (ref), Count (ref)
		T = {}
		Count += 1
	end)
	
	local function isEligible(Moment): boolean
		-- upvalues: ShouldShowMomentInFeedModule (upval), GetModeratedItemsStoreModule (upval), GetDeletedMomentsStoreModule (upval)
		return ShouldShowMomentInFeedModule(Moment) and (not GetModeratedItemsStoreModule(false).getIsModerated(Moment.momentId)(false) and (table.find(GetDeletedMomentsStoreModule(false).getDeletedIds(false), Moment.momentId) == nil and not (Moment.postAsset ~= nil and Moment.postAsset.isAvatar == true)))
	end
	
	return {
		searchAsync = function(p1, p2)
			-- upvalues: MomentsGetMomentsCommentsStoreModuleResult (copy), Store1 (copy), GetReactionsStoreModule (upval), GetShareCountsStoreModule (upval), isEligible (copy)
			local OwnerGeneration = if MomentsGetMomentsCommentsStoreModuleResult then MomentsGetMomentsCommentsStoreModuleResult.getOwnerGeneration(false) else nil
			local SearchAsyncResult = Store1.searchAsync(p1, p2)
			
			if MomentsGetMomentsCommentsStoreModuleResult and OwnerGeneration ~= nil and SearchAsyncResult.commentsByFeedItemId then
				MomentsGetMomentsCommentsStoreModuleResult.upsertMomentComments(SearchAsyncResult.commentsByFeedItemId, OwnerGeneration)
			end
			GetReactionsStoreModule(false).setBatchReactionCounts(SearchAsyncResult.reactionsByMomentId or {})
			GetShareCountsStoreModule(false).setBatchShareCounts(SearchAsyncResult.shareInfoByMomentId or {})
			local MomentIds = {}
			
			for _, Moment in SearchAsyncResult.moments do
				if isEligible(Moment) then
					table.insert(MomentIds, Moment.momentId)
				end
			end
			return {
				momentIds = MomentIds,
				nextCursor = SearchAsyncResult.nextCursor,
				reset = SearchAsyncResult.reset
			}
		end,
		fetchRecommendationsAsync = function()
			-- upvalues: Count (ref), Players (upval), SharedFlagsModule (upval), MomentsGetMomentsCommentsStoreModuleResult (copy), TrendingStore (copy), GetSessionId (copy), Flag (ref), GetReactionsStoreModule (upval), GetShareCountsStoreModule (upval), isEligible (copy), T (ref)
			Count += 1
			local Count1: number = Count
			local UserId = if Players.LocalPlayer then Players.LocalPlayer.UserId else nil
			local OwnerGeneration = if SharedFlagsModule.FFlagMomentsComments and MomentsGetMomentsCommentsStoreModuleResult then MomentsGetMomentsCommentsStoreModuleResult.getOwnerGeneration(false) else nil
			local v1, v2 = TrendingStore.getTrending(GetSessionId(), nil):await()
			
			if Flag or Count1 ~= Count then
				error("recommendations request superseded")
			end
			if UserId ~= (if Players.LocalPlayer then Players.LocalPlayer.UserId else nil) then
				error("recommendations request owner changed")
			end
			if not v1 then
				error(v2)
			end
			GetReactionsStoreModule(false).setBatchReactionCounts(v2.reactionsByMomentId or {})
			GetShareCountsStoreModule(false).setBatchShareCounts(v2.shareInfoByMomentId or {})
			
			if SharedFlagsModule.FFlagMomentsComments and MomentsGetMomentsCommentsStoreModuleResult and OwnerGeneration ~= nil and v2.commentsByFeedItemId then
				MomentsGetMomentsCommentsStoreModuleResult.upsertMomentComments(v2.commentsByFeedItemId, OwnerGeneration)
			end
			local MomentIds = {}
			local T1 = {}
			
			for _, Moment in v2.moments do
				if isEligible(Moment) then
					T1[Moment.momentId] = Moment
					table.insert(MomentIds, Moment.momentId)
				end
			end
			T = T1
			
			return { momentIds = MomentIds }
		end,
		getMoment = function(p3)
			-- upvalues: Store1 (copy), T (ref), isEligible (copy)
			local Moment = Store1.getMoment(p3) or T[p3]
			
			return if Moment == nil or not isEligible(Moment) then nil else Moment
		end,
		getReactionCount = function(p3)
			-- upvalues: GetReactionsStoreModule (upval)
			return GetReactionsStoreModule(false).getTotalReactionCountForMoment(p3)(false)
		end,
		dispose = function()
			-- upvalues: Flag (ref), T (ref), Count (ref), ObserveLocalPlayerUserIdResult (copy), Store1 (copy)
			if not Flag then
				Flag = true
				T = {}
				Count += 1
				ObserveLocalPlayerUserIdResult()
				Store1.dispose()
			end
		end
	}
end