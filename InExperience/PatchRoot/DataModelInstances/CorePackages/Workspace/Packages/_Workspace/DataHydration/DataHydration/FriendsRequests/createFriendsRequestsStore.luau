-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 12.7ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local DataStatus = require(DataHydration.DataHydrationTypes).DataStatus
local GetLocalPlayerUserIdFunction = require(DataHydration.DataHydrationUtils).getLocalPlayerUserId
local MergeListsWithoutDuplicatesFunction = require(DataHydration.DataHydrationUtils).mergeListsWithoutDuplicates
local _ = require(Parent.Signals)
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local FFlagShowRequestsInCarouselForAllUsers = require(Parent.SharedFlags).FFlagShowRequestsInCarouselForAllUsers
local FFlagFriendsStoresRealtimeListener = require(Parent.SharedFlags).FFlagFriendsStoresRealtimeListener
local FFlagAddFriendsPageUpdateOnNewFriendshipRequest = require(Parent.SharedFlags).FFlagAddFriendsPageUpdateOnNewFriendshipRequest
local FFlagAddFriendsPageKeepAcceptedRequest = require(Parent.SharedFlags).FFlagAddFriendsPageKeepAcceptedRequest
local RequestsModule = require(script.Parent.Requests)
local _ = require(script.Parent.FriendsRequestsStoreTypes)
local FriendsStoreModule = require(DataHydration.Friends.FriendsStore)
local FriendshipNotificationsModule = require(DataHydration.Friends.FriendshipNotifications)
local EventType = FriendshipNotificationsModule.EventType
local FriendsRequestsPageSize = game:DefineFastInt("FriendsRequestsPageSize", 25)
local FriendsRequestsCacheTtlSec = game:DefineFastInt("FriendsRequestsCacheTtlSec", 0)

local function getCacheTTL(FriendsRequestsCacheTtlSec: number): number --[[ Line: 51 | Recovered 1 call inlined by the compiler ]]
	return if FriendsRequestsCacheTtlSec > 0 then FriendsRequestsCacheTtlSec else math.huge
end

local function normalizeId(Id) --[[ Line: 55 | Recovered 2 calls inlined by the compiler ]]
	return if Id == nil then nil else tostring(Id)
end

local function normalizeCursor(NextPageCursor) --[[ Line: 62 | Recovered 1 call inlined by the compiler ]]
	return if NextPageCursor == nil or NextPageCursor == "" then nil else NextPageCursor
end

local function normalizeFriendRequest(p1)
	-- upvalues: normalizeId (copy)
	local Id = p1.id
	local NormalizeIdResult = normalizeId(Id)
	
	if not NormalizeIdResult then
		return nil
	end
	local FriendRequest = p1.friendRequest
	local MutualFriendsIds = nil
	
	if p1.mutualFriendsList then
		local List = {}
		
		for _, Value in p1.mutualFriendsList do
			table.insert(List, (tostring(Value)))
		end
		MutualFriendsIds = List
	end
	return {
		id = NormalizeIdResult,
		isUnseen = p1.isUnseen,
		sentAt = if FriendRequest and FriendRequest.sentAt then DateTime.fromIsoDate(FriendRequest.sentAt) else nil,
		sourceUniverseId = if FriendRequest then FriendRequest.sourceUniverseId else nil,
		originSourceType = if FriendRequest then FriendRequest.originSourceType else nil,
		contactName = if FriendRequest then FriendRequest.contactName else nil,
		mutualFriendsIds = MutualFriendsIds
	}
end

local function normalizeGetFriendRequestsResponse(p2)
	-- upvalues: normalizeFriendRequest (copy), normalizeCursor (copy)
	local Requests = {}
	
	for _, Value in if p2 and p2.data then p2.data else {} do
		local NormalizeFriendRequestResult = normalizeFriendRequest(Value)
		
		if NormalizeFriendRequestResult then
			table.insert(Requests, NormalizeFriendRequestResult)
		end
	end
	local NextPageCursor = if p2 then p2.nextPageCursor else nil
	local NormalizeCursorResult = normalizeCursor(NextPageCursor)
	
	return {
		requests = Requests,
		nextPageCursor = NormalizeCursorResult,
		hasMore = NormalizeCursorResult ~= nil
	}
end

local function updateFriendshipStatusesForPage(p3)
	-- upvalues: FriendsStoreModule (copy)
	local GetResult = FriendsStoreModule.get()
	
	for _, Request in p3.requests do
		GetResult.UpdateFriendshipStatus(Request.id, Enum.FriendStatus.FriendRequestReceived)
	end
end

local function mergeFriendsRequestsPage(DataResult, p4, NextPageCursor)
	-- upvalues: MergeListsWithoutDuplicatesFunction (copy)
	return if DataResult then if DataResult.nextPageCursor == NextPageCursor then {
		requests = MergeListsWithoutDuplicatesFunction(DataResult.requests, p4.requests, "id"),
		nextPageCursor = p4.nextPageCursor,
		hasMore = p4.hasMore
	} else DataResult else {
		requests = p4.requests,
		nextPageCursor = p4.nextPageCursor,
		hasMore = p4.hasMore
	}
end

local function resolveLocalUserId(Enabled) --[[ Line: 157 | Recovered 16 calls inlined by the compiler ]]
	-- upvalues: LocalUserIdStore (copy), GetLocalPlayerUserIdFunction (copy)
	local CurrentUserId = LocalUserIdStore.getCurrentUserId(Enabled)
	
	if CurrentUserId == "" then
		local LocalPlayerUserId = GetLocalPlayerUserIdFunction()
		
		return if LocalPlayerUserId then tostring(LocalPlayerUserId) else ""
	else
		return CurrentUserId
	end
end

return function()
	-- upvalues: CreateDataCacheModule (copy), FriendsRequestsCacheTtlSec (copy), CreateDataResolverModule (copy), RequestsModule (copy), FriendsRequestsPageSize (copy), normalizeGetFriendRequestsResponse (copy), updateFriendshipStatusesForPage (copy), FFlagFriendsStoresRealtimeListener (copy), mergeFriendsRequestsPage (copy), LocalUserIdStore (copy), GetLocalPlayerUserIdFunction (copy), DataStatus (copy), FFlagShowRequestsInCarouselForAllUsers (copy), FriendsStoreModule (copy), EventType (copy), FFlagAddFriendsPageUpdateOnNewFriendshipRequest (copy), FFlagAddFriendsPageKeepAcceptedRequest (copy), FriendshipNotificationsModule (copy), getCacheTTL (copy), resolveLocalUserId (copy), normalizeId (copy)
	local DataCacheModule = CreateDataCacheModule(getCacheTTL(FriendsRequestsCacheTtlSec))
	local DataCacheModule1 = CreateDataCacheModule()
	local DataCacheModule2 = CreateDataCacheModule()
	local Flag = false
	local v1 = nil
	
	local function stageSessionId(p4)
		-- upvalues: v1 (ref)
		v1 = if p4 == "" then nil else p4
	end
	
	local DataResolverModule = CreateDataResolverModule({
		supportsMultiGet = false,
		replaceItems = true,
		cache = DataCacheModule,
		fetchFn = function(_, p4)
			-- upvalues: Flag (ref), RequestsModule (upval), FriendsRequestsPageSize (upval), v1 (ref), normalizeGetFriendRequestsResponse (upval), updateFriendshipStatusesForPage (upval), FFlagFriendsStoresRealtimeListener (upval), mergeFriendsRequestsPage (upval)
			local DataResult = if Flag then nil else p4.data(false)
			Flag = false
			local NextPageCursor = if DataResult then DataResult.nextPageCursor else nil
			
			return RequestsModule.GetFriendsRequests(NextPageCursor, FriendsRequestsPageSize, v1):andThen(function(Result)
				-- upvalues: normalizeGetFriendRequestsResponse (upval), updateFriendshipStatusesForPage (upval), DataResult (copy), FFlagFriendsStoresRealtimeListener (upval), p4 (copy), mergeFriendsRequestsPage (upval), NextPageCursor (copy)
				local NormalizeGetFriendRequestsResponseResult = normalizeGetFriendRequestsResponse(Result)
				updateFriendshipStatusesForPage(NormalizeGetFriendRequestsResponseResult)
				
				return (mergeFriendsRequestsPage(FFlagFriendsStoresRealtimeListener and DataResult and p4.data(false) or DataResult, NormalizeGetFriendRequestsResponseResult, NextPageCursor))
			end):catch(function(Err)
				error(Err)
			end)
		end
	})
	local DataResolverModule1 = CreateDataResolverModule({
		supportsMultiGet = false,
		replaceItems = true,
		cache = DataCacheModule1,
		fetchFn = function(_)
			-- upvalues: RequestsModule (upval)
			return RequestsModule.GetFriendRequestsCount():andThen(function(Result)
				return if Result and Result.count then Result.count else 0
			end)
		end
	})
	local DataResolverModule2 = CreateDataResolverModule({
		supportsMultiGet = false,
		replaceItems = true,
		cache = DataCacheModule2,
		fetchFn = function(_)
			-- upvalues: RequestsModule (upval)
			return RequestsModule.GetNewFriendRequestsCount():andThen(function(Result)
				return if Result and Result.count then Result.count else 0
			end)
		end
	})
	
	local function removeFriendRequestByUserId(OtherUserId)
		-- upvalues: LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), DataResolverModule (copy), DataCacheModule (copy), resolveLocalUserId (upval)
		local ResolveLocalUserIdResult: string = resolveLocalUserId(false)
		local DataResult = DataResolverModule.getCachedItem(ResolveLocalUserIdResult).data(false)
		
		if DataResult == nil then return end
		local Requests = {}
		local Flag = false
		
		for _, Request in DataResult.requests do
			if Request.id == OtherUserId then
				Flag = true
			else
				table.insert(Requests, Request)
			end
		end
		if Flag then
			DataCacheModule.replaceItem(ResolveLocalUserIdResult, {
				requests = Requests,
				nextPageCursor = DataResult.nextPageCursor,
				hasMore = DataResult.hasMore
			})
		end
	end
	
	local function appendNewUserId(OtherUserId)
		-- upvalues: LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), DataResolverModule (copy), FFlagShowRequestsInCarouselForAllUsers (upval), v1 (ref), Flag (ref), DataCacheModule (copy), FriendsStoreModule (upval), resolveLocalUserId (upval), normalizeId (upval)
		local NormalizeIdResult = normalizeId(OtherUserId)
		
		if not NormalizeIdResult then return end
		local ResolveLocalUserIdResult: string = resolveLocalUserId(false)
		local DataResult = DataResolverModule.getCachedItem(ResolveLocalUserIdResult).data(false)
		local Data = { isUnseen = true, id = NormalizeIdResult }
		
		if DataResult == nil then
			if FFlagShowRequestsInCarouselForAllUsers then
				local ResolveLocalUserIdResult1: string = resolveLocalUserId(false)
				if not DataResolverModule.isRequestInQueueOrInFlight(ResolveLocalUserIdResult1) then
					v1 = nil
					Flag = true
					DataResolverModule.fetchItem(ResolveLocalUserIdResult1)
				end
			else
				DataCacheModule.replaceItem(ResolveLocalUserIdResult, {
					nextPageCursor = nil,
					hasMore = false,
					requests = { Data }
				})
			end
		else
			local Requests = { Data }
			
			for _, Request in DataResult.requests do
				if Request.id ~= NormalizeIdResult then
					table.insert(Requests, Request)
				end
			end
			DataCacheModule.replaceItem(ResolveLocalUserIdResult, {
				requests = Requests,
				nextPageCursor = DataResult.nextPageCursor,
				hasMore = DataResult.hasMore
			})
		end
		FriendsStoreModule.get().UpdateFriendshipStatus(NormalizeIdResult, Enum.FriendStatus.FriendRequestReceived)
	end
	
	local function handleFriendshipNotification(p4)
		-- upvalues: EventType (upval), LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), DataResolverModule (copy), FFlagAddFriendsPageUpdateOnNewFriendshipRequest (upval), appendNewUserId (copy), FFlagAddFriendsPageKeepAcceptedRequest (upval), removeFriendRequestByUserId (copy), DataResolverModule1 (copy), resolveLocalUserId (upval)
		local EventType1 = p4.eventType
		local NoIsLocalUserSender: boolean = EventType1 == EventType.Requested and not p4.isLocalUserSender
		
		if not NoIsLocalUserSender and (EventType1 ~= EventType.Declined and EventType1 ~= EventType.Created) then return end
		local ResolveLocalUserIdResult: string = resolveLocalUserId(false)
		if NoIsLocalUserSender then
			local HasDataResult = DataResolverModule.getCachedItem(ResolveLocalUserIdResult).data(false) ~= nil
			
			if FFlagAddFriendsPageUpdateOnNewFriendshipRequest and HasDataResult then
				appendNewUserId(p4.otherUserId)
			end
		elseif EventType1 == EventType.Declined or not FFlagAddFriendsPageKeepAcceptedRequest then
			removeFriendRequestByUserId(p4.otherUserId)
		end
		if DataResolverModule1.isRequestInQueueOrInFlight(ResolveLocalUserIdResult) or DataResolverModule1.getCachedItem(ResolveLocalUserIdResult).data(false) ~= nil then
			DataResolverModule1.refetchItem(ResolveLocalUserIdResult)
		end
	end
	
	local ObserveResult = if FFlagFriendsStoresRealtimeListener then FriendshipNotificationsModule.observe(function()
		-- upvalues: LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval)
		local CurrentUserId = LocalUserIdStore.getCurrentUserId(false)
		
		if CurrentUserId == "" then
			local LocalPlayerUserId = GetLocalPlayerUserIdFunction()
			
			return if LocalPlayerUserId then tostring(LocalPlayerUserId) else ""
		else
			return CurrentUserId
		end
	end, handleFriendshipNotification) else nil
	
	return {
		getFriendsRequests = function(p4)
			-- upvalues: LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), DataResolverModule (copy), v1 (ref), Flag (ref), resolveLocalUserId (upval)
			local ResolveLocalUserIdResult: string = resolveLocalUserId(false)
			if p4 and p4.skipFetch then
				return DataResolverModule.getCachedItem(ResolveLocalUserIdResult)
			end
			if p4 and p4.forceFetch then
				local SessionId = if p4 then p4.sessionId else nil
				local ResolveLocalUserIdResult1: string = resolveLocalUserId(false)
				if not DataResolverModule.isRequestInQueueOrInFlight(ResolveLocalUserIdResult1) then
					v1 = if SessionId == "" then nil else SessionId
					Flag = true
					DataResolverModule.fetchItem(ResolveLocalUserIdResult1)
				end
			end
			local SessionId = if p4 then p4.sessionId else nil
			v1 = if SessionId == "" then nil else SessionId
			
			return DataResolverModule.getAndFetchItem(ResolveLocalUserIdResult)
		end,
		fetchMoreFriendsRequests = function(p4)
			-- upvalues: LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), DataResolverModule (copy), DataStatus (upval), v1 (ref), resolveLocalUserId (upval)
			local ResolveLocalUserIdResult: string = resolveLocalUserId(false)
			local CachedItem = DataResolverModule.getCachedItem(ResolveLocalUserIdResult)
			local DataResult = CachedItem.data(false)
			
			if DataResult == nil or not DataResult.hasMore or DataResult.nextPageCursor == nil then return end
			if CachedItem.status(false) == DataStatus.NotReady then return end
			if not DataResolverModule.isRequestInQueueOrInFlight(ResolveLocalUserIdResult) then
				v1 = if p4 == "" then nil else p4
				DataResolverModule.fetchItem(ResolveLocalUserIdResult)
			end
		end,
		refetchFriendRequests = function(p4)
			-- upvalues: LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), DataResolverModule (copy), v1 (ref), Flag (ref), resolveLocalUserId (upval)
			local ResolveLocalUserIdResult: string = resolveLocalUserId(false)
			if not DataResolverModule.isRequestInQueueOrInFlight(ResolveLocalUserIdResult) then
				v1 = if p4 == "" then nil else p4
				Flag = true
				DataResolverModule.fetchItem(ResolveLocalUserIdResult)
			end
		end,
		declineAllFriendRequests = function()
			-- upvalues: RequestsModule (upval), LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), DataCacheModule (copy), DataCacheModule1 (copy), resolveLocalUserId (upval)
			return RequestsModule.DeclineAllFriendRequests():andThen(function(Result)
				-- upvalues: LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), DataCacheModule (upval), DataCacheModule1 (upval), resolveLocalUserId (upval)
				local ResolveLocalUserIdResult: string = resolveLocalUserId(false)
				DataCacheModule.replaceItem(ResolveLocalUserIdResult, { nextPageCursor = nil, hasMore = false, requests = {} })
				DataCacheModule1.replaceItem(ResolveLocalUserIdResult, 0)
				
				return Result
			end)
		end,
		removeFriendRequestByUserId = removeFriendRequestByUserId,
		appendNewUserId = appendNewUserId,
		getFriendsRequestCount = function(p4)
			-- upvalues: LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), DataResolverModule1 (copy), resolveLocalUserId (upval)
			local ResolveLocalUserIdResult: string = resolveLocalUserId(false)
			if p4 and p4.skipFetch then
				return DataResolverModule1.getCachedItem(ResolveLocalUserIdResult)
			end
			if p4 and p4.forceFetch then
				local FetchItemFunction: (any) -> () = DataResolverModule1.fetchItem
				local ResolveLocalUserIdResult1: string = resolveLocalUserId(false)
				FetchItemFunction(ResolveLocalUserIdResult1)
			end
			return DataResolverModule1.getAndFetchItem(ResolveLocalUserIdResult)
		end,
		refetchFriendRequestCount = function()
			-- upvalues: DataResolverModule1 (copy), LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), resolveLocalUserId (upval)
			local FetchItemFunction: (any) -> () = DataResolverModule1.fetchItem
			local ResolveLocalUserIdResult: string = resolveLocalUserId(false)
			FetchItemFunction(ResolveLocalUserIdResult)
		end,
		getNewFriendsRequestCount = function(p4)
			-- upvalues: LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), DataResolverModule2 (copy), resolveLocalUserId (upval)
			local ResolveLocalUserIdResult: string = resolveLocalUserId(false)
			if p4 and p4.skipFetch then
				return DataResolverModule2.getCachedItem(ResolveLocalUserIdResult)
			else
				return DataResolverModule2.getAndFetchItem(ResolveLocalUserIdResult)
			end
		end,
		refetchNewFriendRequestCount = function()
			-- upvalues: DataResolverModule2 (copy), LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), resolveLocalUserId (upval)
			local FetchItemFunction: (any) -> () = DataResolverModule2.fetchItem
			local ResolveLocalUserIdResult: string = resolveLocalUserId(false)
			FetchItemFunction(ResolveLocalUserIdResult)
		end,
		clearNewFriendRequest = function()
			-- upvalues: RequestsModule (upval), DataCacheModule2 (copy), LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), resolveLocalUserId (upval)
			return RequestsModule.ClearNewFriendRequests():andThen(function()
				-- upvalues: DataCacheModule2 (upval), LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), resolveLocalUserId (upval)
				local ReplaceItemFunction: (any, any) -> () = DataCacheModule2.replaceItem
				local ResolveLocalUserIdResult: string = resolveLocalUserId(false)
				ReplaceItemFunction(ResolveLocalUserIdResult, 0)
			end)
		end,
		clearNewFriendRequestCount = function()
			-- upvalues: DataCacheModule2 (copy), LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), resolveLocalUserId (upval)
			local ReplaceItemFunction: (any, any) -> () = DataCacheModule2.replaceItem
			local ResolveLocalUserIdResult: string = resolveLocalUserId(false)
			ReplaceItemFunction(ResolveLocalUserIdResult, 0)
		end,
		clear = function()
			-- upvalues: DataResolverModule (copy), DataResolverModule1 (copy), DataResolverModule2 (copy)
			DataResolverModule.clear()
			DataResolverModule1.clear()
			DataResolverModule2.clear()
		end,
		dispose = function()
			-- upvalues: DataResolverModule (copy), DataResolverModule1 (copy), DataResolverModule2 (copy), ObserveResult (ref)
			DataResolverModule.dispose()
			DataResolverModule1.dispose()
			DataResolverModule2.dispose()
			
			if ObserveResult then
				ObserveResult()
			end
		end
	}
end