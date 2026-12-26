-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 21.6ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local DataStatus = require(DataHydration.DataHydrationTypes).DataStatus
local GetLocalPlayerUserIdFunction = require(DataHydration.DataHydrationUtils).getLocalPlayerUserId
local MergeListsWithoutDuplicatesFunction = require(DataHydration.DataHydrationUtils).mergeListsWithoutDuplicates
local CryoModule = require(Parent.Cryo)
local SignalsModule = require(Parent.Signals)
local SharedFlagsModule = require(Parent.SharedFlags)
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local FFlagFriendsStoreSortOnlineFriendsByRank = SharedFlagsModule.FFlagFriendsStoreSortOnlineFriendsByRank
local FFlagPresenceRefetchTelemetryEnabledModule = require(DataHydration.Flags.FFlagPresenceRefetchTelemetryEnabled)
local FFlagAddFriendsPageTrustedFriendRequestSection = require(Parent.SharedFlags).FFlagAddFriendsPageTrustedFriendRequestSection
local FFlagPresenceLocationType = SharedFlagsModule.FFlagPresenceLocationType
local FFlagFriendsStoresRealtimeListener = SharedFlagsModule.FFlagFriendsStoresRealtimeListener
local RequestsModule = require(DataHydration.Friends.Requests)
local FriendshipNotificationsModule = require(DataHydration.Friends.FriendshipNotifications)
local EventType = FriendshipNotificationsModule.EventType
local FindFriendsSortModule = require(DataHydration.Friends.Enums.FindFriendsSort)
local MapFriendshipStatusToEnumModule = require(DataHydration.Friends.mapFriendshipStatusToEnum)
local PresenceStoreModule = require(DataHydration.Presence.PresenceStore)
local NormalizePresenceRawDataModule = require(DataHydration.Presence.normalizePresenceRawData)
local PresenceTypeModule = require(DataHydration.Presence.Enums.PresenceType)
local _ = require(DataHydration.Presence.createPresenceStore)
game:DefineFastInt("FriendsStoreProcessDelaySec", 1)

local function getFIntFriendsStoreProcessDelaySec()
	return game:GetFastInt("FriendsStoreProcessDelaySec")
end

local OnlineFriendsCacheTtlSec = game:DefineFastInt("OnlineFriendsCacheTtlSec", 0)
local IsFriendsWithCacheTtlSec = game:DefineFastInt("IsFriendsWithCacheTtlSec", 0)
local AllFriendsCacheTtlSec = game:DefineFastInt("AllFriendsCacheTtlSec", 0)
local FriendshipStatusCacheTtlSec = game:DefineFastInt("FriendshipStatusCacheTtlSec", 0)
local FriendsCountCacheTtlSec = game:DefineFastInt("FriendsCountCacheTtlSec", 0)

local function getCacheTTL(AllFriendsCacheTtlSec: number): number --[[ Line: 149 | Recovered 5 calls inlined by the compiler ]]
	return if AllFriendsCacheTtlSec and AllFriendsCacheTtlSec > 0 then AllFriendsCacheTtlSec else math.huge
end

local FriendsPageSize = game:DefineFastInt("FriendsPageSize", 50)
local InitialFriendsPageSize = game:DefineFastInt("InitialFriendsPageSize", 20)

local function normalizeId(Id) --[[ Line: 156 | Recovered 5 calls inlined by the compiler ]]
	return if Id then tostring(Id) else nil
end

local function normalizeStoredOnlineFriendRow(p1)
	return if p1 and type(p1) == "table" and p1.id ~= nil then {
		id = tostring(p1.id),
		sortScore = tonumber(p1.sortScore) or 0
	} else nil
end

local function normalizePresenceFromOnlineFriendsRow(p1)
	-- upvalues: FFlagPresenceLocationType (copy), NormalizePresenceRawDataModule (copy)
	if not p1 or type(p1) ~= "table" or p1.id == nil then
		return nil
	end
	local UserPresence = p1.userPresence
	
	if UserPresence and type(UserPresence) == "table" then
		return NormalizePresenceRawDataModule({
			userPresenceType = UserPresence.UserPresenceType,
			lastLocation = UserPresence.lastLocation,
			lastOnline = UserPresence.lastOnline,
			gameId = UserPresence.gameInstanceId,
			placeId = UserPresence.placeId,
			rootPlaceId = UserPresence.rootPlaceId,
			universeId = UserPresence.universeId,
			locationType = if FFlagPresenceLocationType then UserPresence.UserLocationType else nil
		}, p1.id)
	else
		return nil
	end
end

local function normalizeFindFriendsNextCursor(NextCursor) --[[ Line: 199 | Recovered 3 calls inlined by the compiler ]]
	return if NextCursor == nil or NextCursor == "" then nil else NextCursor
end

local function normalizeFindFriendsPageResponse(p1)
	-- upvalues: normalizeId (copy), normalizeFindFriendsNextCursor (copy)
	local Friends = {}
	
	for _, Value in if p1 and p1.PageItems then p1.PageItems else {} do
		local Id = Value.id
		local NormalizeIdResult = normalizeId(Id)
		
		if NormalizeIdResult then
			table.insert(Friends, { id = NormalizeIdResult })
		end
	end
	local NextCursor = if p1 then p1.NextCursor else nil
	local NormalizeFindFriendsNextCursorResult = normalizeFindFriendsNextCursor(NextCursor)
	
	return {
		friends = Friends,
		nextCursor = NormalizeFindFriendsNextCursorResult,
		hasMore = if p1 and p1.HasMore ~= nil then p1.HasMore else NormalizeFindFriendsNextCursorResult ~= nil
	}
end

local function mergeListsWithoutDuplicates(Tbl, Friends, Str)
	-- upvalues: CryoModule (copy)
	if not Friends or #Friends == 0 then
		return if Tbl then Tbl else {}
	elseif Tbl and #Tbl ~= 0 then
		local Set = CryoModule.List.toSet(CryoModule.List.map(Tbl, function(p2)
			-- upvalues: Str (copy)
			return if Str then p2[Str] else p2
		end))
		local FilterResult = CryoModule.List.filter(Friends, function(p2): boolean
			-- upvalues: Str (copy), Set (copy)
			return not Set[if Str then p2[Str] else p2]
		end)
		
		return CryoModule.List.join(table.clone(Tbl), FilterResult)
	else
		return Friends
	end
end

local function mergeAllFriendsPage(DataResult, p2, NextCursor)
	-- upvalues: FFlagAddFriendsPageTrustedFriendRequestSection (copy), MergeListsWithoutDuplicatesFunction (copy), mergeListsWithoutDuplicates (copy), normalizeFindFriendsNextCursor (copy)
	if DataResult then
		local NextCursor1 = DataResult.nextCursor
		local NormalizeFindFriendsNextCursorResult = normalizeFindFriendsNextCursor(NextCursor1)
		local NormalizeFindFriendsNextCursorResult1 = normalizeFindFriendsNextCursor(NextCursor)
		
		return if NormalizeFindFriendsNextCursorResult == NormalizeFindFriendsNextCursorResult1 then {
			friends = if FFlagAddFriendsPageTrustedFriendRequestSection then MergeListsWithoutDuplicatesFunction(DataResult.friends, p2.friends, "id") else mergeListsWithoutDuplicates(DataResult.friends, p2.friends, "id"),
			nextCursor = p2.nextCursor,
			hasMore = p2.hasMore
		} else DataResult
	else
		return {
			friends = p2.friends,
			nextCursor = p2.nextCursor,
			hasMore = p2.hasMore
		}
	end
end

local function resolveLocalUserId(p2) --[[ Line: 282 | Recovered 18 calls inlined by the compiler ]]
	-- upvalues: LocalUserIdStore (copy), GetLocalPlayerUserIdFunction (copy)
	local CurrentUserId = LocalUserIdStore.getCurrentUserId(p2)
	
	if CurrentUserId == "" then
		local LocalPlayerUserId = GetLocalPlayerUserIdFunction()
		
		return if LocalPlayerUserId then tostring(LocalPlayerUserId) else ""
	else
		return CurrentUserId
	end
end

return function()
	-- upvalues: PresenceStoreModule (copy), CreateDataCacheModule (copy), OnlineFriendsCacheTtlSec (copy), IsFriendsWithCacheTtlSec (copy), AllFriendsCacheTtlSec (copy), FriendshipStatusCacheTtlSec (copy), FriendsCountCacheTtlSec (copy), LocalUserIdStore (copy), GetLocalPlayerUserIdFunction (copy), FFlagAddFriendsPageTrustedFriendRequestSection (copy), MergeListsWithoutDuplicatesFunction (copy), mergeListsWithoutDuplicates (copy), NormalizePresenceRawDataModule (copy), PresenceTypeModule (copy), normalizeStoredOnlineFriendRow (copy), normalizePresenceFromOnlineFriendsRow (copy), CreateDataResolverModule (copy), RequestsModule (copy), MapFriendshipStatusToEnumModule (copy), CryoModule (copy), FriendsPageSize (copy), InitialFriendsPageSize (copy), FindFriendsSortModule (copy), normalizeFindFriendsPageResponse (copy), mergeAllFriendsPage (copy), SignalsModule (copy), FFlagFriendsStoreSortOnlineFriendsByRank (copy), DataStatus (copy), EventType (copy), FFlagFriendsStoresRealtimeListener (copy), FriendshipNotificationsModule (copy), FFlagPresenceRefetchTelemetryEnabledModule (copy), getCacheTTL (copy), resolveLocalUserId (copy), normalizeId (copy)
	local GetResult = PresenceStoreModule.get()
	local DataCacheModule = CreateDataCacheModule(getCacheTTL(OnlineFriendsCacheTtlSec))
	local IsFriendsWithCacheTtlSec1: number = IsFriendsWithCacheTtlSec
	local DataCacheModule1 = CreateDataCacheModule(getCacheTTL(IsFriendsWithCacheTtlSec1))
	local DataCacheModule2 = CreateDataCacheModule(getCacheTTL(AllFriendsCacheTtlSec))
	local Flag = false
	local DataCacheModule3 = CreateDataCacheModule(getCacheTTL(FriendshipStatusCacheTtlSec))
	local DataCacheModule4 = CreateDataCacheModule(getCacheTTL(FriendsCountCacheTtlSec))
	local Tbl = {}
	
	local function appendUserToAllFriends(Id)
		-- upvalues: LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), DataCacheModule2 (copy), FFlagAddFriendsPageTrustedFriendRequestSection (upval), MergeListsWithoutDuplicatesFunction (upval), mergeListsWithoutDuplicates (upval), resolveLocalUserId (upval)
		local ResolveLocalUserIdResult: string = resolveLocalUserId(false)
		local DataResult = DataCacheModule2.getItem(ResolveLocalUserIdResult).data(false)
		
		if DataResult then
			local Id1 = if FFlagAddFriendsPageTrustedFriendRequestSection then MergeListsWithoutDuplicatesFunction(DataResult.friends, { { id = Id } }, "id") else mergeListsWithoutDuplicates(DataResult.friends, { { id = Id } }, "id")
			
			if #Id1 == #DataResult.friends then return end
			DataCacheModule2.replaceItem(ResolveLocalUserIdResult, {
				friends = Id1,
				nextCursor = DataResult.nextCursor,
				hasMore = DataResult.hasMore
			})
		end
	end
	
	local function UpdateIsFriendsWith(Id, IsFriendMatch)
		-- upvalues: DataCacheModule1 (copy), appendUserToAllFriends (copy), DataCacheModule3 (copy), GetResult (copy)
		DataCacheModule1.replaceItem(Id, IsFriendMatch)
		
		if IsFriendMatch then
			appendUserToAllFriends(Id)
			DataCacheModule3.replaceItem(Id, Enum.FriendStatus.Friend)
		end
		if not IsFriendMatch then
			GetResult.UpdateUserPresence(Id, nil, { isUpdatedRealtime = false })
		end
	end
	
	local function updateOnlineFriendDependecies(Id, p2) --[[ Line: 370 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: GetResult (copy), DataCacheModule1 (copy), appendUserToAllFriends (copy), DataCacheModule3 (copy)
		GetResult.UpdateUserPresence(Id, p2, { isUpdatedRealtime = true })
		DataCacheModule1.replaceItem(Id, true)
		appendUserToAllFriends(Id)
		DataCacheModule3.replaceItem(Id, Enum.FriendStatus.Friend)
	end
	
	local function updateOfflineFriendDependencies(Id)
		-- upvalues: GetResult (copy), NormalizePresenceRawDataModule (upval), PresenceTypeModule (upval), DataCacheModule1 (copy), appendUserToAllFriends (copy), DataCacheModule3 (copy)
		GetResult.UpdateUserPresence(Id, GetResult.GetPresenceByUserId(Id, { skipFetch = true }).data(false) or NormalizePresenceRawDataModule({ userPresenceType = PresenceTypeModule.Offline }), { isUpdatedRealtime = true })
		DataCacheModule1.replaceItem(Id, true)
		appendUserToAllFriends(Id)
		DataCacheModule3.replaceItem(Id, Enum.FriendStatus.Friend)
	end
	
	local function applyGetOnlineFriendsResponseBody(p2)
		-- upvalues: normalizeStoredOnlineFriendRow (upval), normalizePresenceFromOnlineFriendsRow (upval), GetResult (copy), DataCacheModule1 (copy), appendUserToAllFriends (copy), DataCacheModule3 (copy), updateOnlineFriendDependecies (copy), normalizeId (upval)
		local T = {}
		
		for _, Value in p2 and p2.data or {} do
			local Id = Value.id
			local NormalizeIdResult = normalizeId(Id)
			local NormalizeStoredOnlineFriendRowResult = normalizeStoredOnlineFriendRow(Value)
			local NormalizePresenceFromOnlineFriendsRowResult = normalizePresenceFromOnlineFriendsRow(Value)
			
			if NormalizeIdResult then
				T[NormalizeIdResult] = NormalizeStoredOnlineFriendRowResult
				updateOnlineFriendDependecies(NormalizeIdResult, NormalizePresenceFromOnlineFriendsRowResult)
			end
		end
		return T
	end
	
	local DataResolverModule = CreateDataResolverModule({
		supportsMultiGet = false,
		replaceItems = true,
		cache = DataCacheModule,
		fetchFn = function(p3, p4)
			-- upvalues: RequestsModule (upval), GetResult (copy), NormalizePresenceRawDataModule (upval), PresenceTypeModule (upval), applyGetOnlineFriendsResponseBody (copy), normalizeId (upval)
			local DataResult = p4.data(false) or {}
			
			return RequestsModule.GetOnlineFriends(p3):andThen(function(Result)
				-- upvalues: DataResult (copy), GetResult (upval), NormalizePresenceRawDataModule (upval), PresenceTypeModule (upval), applyGetOnlineFriendsResponseBody (upval), normalizeId (upval)
				for _, Value in DataResult do
					local Id = Value and Value.id
					local NormalizeIdResult = normalizeId(Id)
					
					if NormalizeIdResult then
						GetResult.UpdateUserPresence(NormalizeIdResult, NormalizePresenceRawDataModule({ userPresenceType = PresenceTypeModule.Offline }), { isUpdatedRealtime = true })
					end
				end
				return (applyGetOnlineFriendsResponseBody(Result))
			end):catch(function(Err)
				error(Err)
			end)
		end
	})
	
	local function fetchFriendshipStatuses(p5)
		-- upvalues: LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), RequestsModule (upval), MapFriendshipStatusToEnumModule (upval), resolveLocalUserId (upval), normalizeId (upval)
		local ResolveLocalUserIdResult: string = resolveLocalUserId(false)
		return RequestsModule.MultiGetFriendshipStatuses(ResolveLocalUserIdResult, p5):andThen(function(Result)
			-- upvalues: MapFriendshipStatusToEnumModule (upval), normalizeId (upval)
			local T = {}
			
			for _, Value in Result and Result.data or {} do
				local Id = Value.id
				local v1 = normalizeId(Id)
				
				if v1 then
					T[v1] = MapFriendshipStatusToEnumModule(Value.status)
				end
			end
			return T
		end)
	end
	
	local DataResolverModule1 = CreateDataResolverModule({
		cache = DataCacheModule1,
		queueProcessDelaySec = game:GetFastInt("FriendsStoreProcessDelaySec"),
		fetchFn = function(p6)
			-- upvalues: CryoModule (upval), LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), RequestsModule (upval), MapFriendshipStatusToEnumModule (upval), DataCacheModule3 (copy), resolveLocalUserId (upval)
			local KeysResult = CryoModule.Dictionary.keys(p6)
			local ResolveLocalUserIdResult: string = resolveLocalUserId(false)
			return RequestsModule.MultiGetFriendshipStatuses(ResolveLocalUserIdResult, KeysResult):andThen(function(Result)
				-- upvalues: MapFriendshipStatusToEnumModule (upval)
				local T = {}
				
				for _, Value in Result and Result.data or {} do
					local Id = Value.id
					local v1 = normalizeId(Id)
					
					if v1 then
						T[v1] = MapFriendshipStatusToEnumModule(Value.status)
					end
				end
				return T
			end):andThen(function(Result)
				-- upvalues: DataCacheModule3 (upval)
				DataCacheModule3.replaceItems(Result)
				local T = {}
				
				for i, Value in Result do
					T[i] = Value == Enum.FriendStatus.Friend
				end
				return T
			end)
		end
	})
	local DataResolverModule2 = CreateDataResolverModule({
		cache = DataCacheModule3,
		queueProcessDelaySec = game:GetFastInt("FriendsStoreProcessDelaySec"),
		fetchFn = function(p7)
			-- upvalues: CryoModule (upval), LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), RequestsModule (upval), MapFriendshipStatusToEnumModule (upval), DataCacheModule1 (copy), resolveLocalUserId (upval)
			local KeysResult = CryoModule.Dictionary.keys(p7)
			local ResolveLocalUserIdResult: string = resolveLocalUserId(false)
			return RequestsModule.MultiGetFriendshipStatuses(ResolveLocalUserIdResult, KeysResult):andThen(function(Result)
				-- upvalues: MapFriendshipStatusToEnumModule (upval)
				local T = {}
				
				for _, Value in Result and Result.data or {} do
					local Id = Value.id
					local v2 = normalizeId(Id)
					
					if v2 then
						T[v2] = MapFriendshipStatusToEnumModule(Value.status)
					end
				end
				return T
			end):andThen(function(Result)
				-- upvalues: DataCacheModule1 (upval)
				local T = {}
				
				for i, Value in Result do
					T[i] = Value == Enum.FriendStatus.Friend
				end
				DataCacheModule1.replaceItems(T)
				
				return Result
			end)
		end
	})
	local DataResolverModule3 = CreateDataResolverModule({
		supportsMultiGet = false,
		replaceItems = true,
		cache = DataCacheModule2,
		fetchFn = function(p8, p9)
			-- upvalues: Flag (ref), FriendsPageSize (upval), InitialFriendsPageSize (upval), RequestsModule (upval), FindFriendsSortModule (upval), normalizeFindFriendsPageResponse (upval), updateOfflineFriendDependencies (copy), mergeAllFriendsPage (upval)
			local DataResult = if Flag then nil else p9.data(false)
			Flag = false
			local NextCursor = if DataResult then DataResult.nextCursor else nil
			
			return RequestsModule.GetFindFriendsPage(p8, {
				limit = if DataResult then FriendsPageSize else InitialFriendsPageSize,
				cursor = NextCursor,
				sort = FindFriendsSortModule.FriendshipScore
			}):andThen(function(Result)
				-- upvalues: normalizeFindFriendsPageResponse (upval), updateOfflineFriendDependencies (upval), mergeAllFriendsPage (upval), DataResult (copy), NextCursor (copy)
				local NormalizeFindFriendsPageResponseResult = normalizeFindFriendsPageResponse(Result)
				
				for _, Friend in NormalizeFindFriendsPageResponseResult.friends do
					updateOfflineFriendDependencies(Friend.id)
				end
				return (mergeAllFriendsPage(DataResult, NormalizeFindFriendsPageResponseResult, NextCursor))
			end):catch(function(Err)
				error(Err)
			end)
		end
	})
	local DataResolverModule4 = CreateDataResolverModule({
		supportsMultiGet = false,
		replaceItems = true,
		cache = DataCacheModule4,
		fetchFn = function(p10)
			-- upvalues: RequestsModule (upval)
			return RequestsModule.GetFriendsCountFromUserId(p10):andThen(function(Result)
				return if Result then Result.count else 0
			end)
		end
	})
	local Computed = SignalsModule.createComputed(function(p10)
		-- upvalues: LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), DataResolverModule (copy), GetResult (copy), DataResolverModule1 (copy), PresenceTypeModule (upval), FFlagFriendsStoreSortOnlineFriendsByRank (upval), resolveLocalUserId (upval)
		local ResolveLocalUserIdResult: string = resolveLocalUserId(p10)
		local DataResult = DataResolverModule.getAndFetchItem(ResolveLocalUserIdResult).data(p10)
		
		if DataResult == nil then
			return nil
		end
		local List = {}
		
		for _, Value in pairs(DataResult) do
			if Value then
				local DataResult1 = GetResult.GetPresenceByUserId(Value.id, { skipFetch = true }).data(p10)
				
				if DataResolverModule1.getCachedItem(Value.id).data(p10) and DataResult1 and DataResult1.userPresenceType and DataResult1.userPresenceType ~= PresenceTypeModule.Offline then
					table.insert(List, {
						id = Value.id,
						sortScore = Value.sortScore,
						presence = DataResult1
					})
				end
			end
		end
		if FFlagFriendsStoreSortOnlineFriendsByRank then
			table.sort(List, function(A, B): boolean
				return B.sortScore < A.sortScore
			end)
		end
		return List
	end)
	local Computed1 = SignalsModule.createComputed(function(p11)
		-- upvalues: LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), DataResolverModule (copy), resolveLocalUserId (upval)
		local ResolveLocalUserIdResult: string = resolveLocalUserId(p11)
		return DataResolverModule.getCachedItem(ResolveLocalUserIdResult).status(p11)
	end)
	local Computed2 = SignalsModule.createComputed(function(p11)
		-- upvalues: LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), DataResolverModule3 (copy), CryoModule (upval), DataResolverModule1 (copy), resolveLocalUserId (upval)
		local ResolveLocalUserIdResult: string = resolveLocalUserId(p11)
		local DataResult = DataResolverModule3.getAndFetchItem(ResolveLocalUserIdResult).data(p11)
		
		return if DataResult == nil then nil else {
			friends = CryoModule.List.filter(DataResult.friends or {}, function(p12)
				-- upvalues: DataResolverModule1 (upval), p11 (copy)
				return DataResolverModule1.getCachedItem(p12.id).data(p11)
			end),
			hasMore = DataResult.hasMore,
			nextCursor = DataResult.nextCursor
		}
	end)
	local Computed3 = SignalsModule.createComputed(function(p11)
		-- upvalues: LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), DataResolverModule3 (copy), resolveLocalUserId (upval)
		local ResolveLocalUserIdResult: string = resolveLocalUserId(p11)
		return DataResolverModule3.getCachedItem(ResolveLocalUserIdResult).status(p11)
	end)
	
	local function handleFriendshipNotification(p11)
		-- upvalues: EventType (upval), DataCacheModule3 (copy), UpdateIsFriendsWith (copy)
		local EventType1 = p11.eventType
		local FriendRequestSent = if EventType1 == EventType.Requested then if p11.isLocalUserSender then Enum.FriendStatus.FriendRequestSent else Enum.FriendStatus.FriendRequestReceived elseif EventType1 == EventType.Created then Enum.FriendStatus.Friend elseif EventType1 == EventType.Destroyed or EventType1 == EventType.Declined then Enum.FriendStatus.NotFriend else nil
		
		if FriendRequestSent then
			local OtherUserId = p11.otherUserId
			DataCacheModule3.replaceItem(OtherUserId, FriendRequestSent)
			UpdateIsFriendsWith(OtherUserId, FriendRequestSent == Enum.FriendStatus.Friend)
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
		GetOnlineFriends = function()
			-- upvalues: LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), DataResolverModule (copy), Computed (copy), resolveLocalUserId (upval)
			local ResolveLocalUserIdResult: string = resolveLocalUserId(false)
			DataResolverModule.getAndFetchItem(ResolveLocalUserIdResult)
			
			return Computed
		end,
		GetOnlineFriendsStatus = function()
			-- upvalues: Computed1 (copy)
			return Computed1
		end,
		RefetchOnlineFriends = function()
			-- upvalues: DataResolverModule (copy), LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), resolveLocalUserId (upval)
			local FetchItemFunction: (any) -> () = DataResolverModule.fetchItem
			local ResolveLocalUserIdResult: string = resolveLocalUserId(false)
			FetchItemFunction(ResolveLocalUserIdResult)
		end,
		GetOnlineFriendsByUniverseId = function(Key)
			-- upvalues: LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), DataResolverModule (copy), Tbl (copy), SignalsModule (upval), Computed (copy), resolveLocalUserId (upval)
			local ResolveLocalUserIdResult: string = resolveLocalUserId(false)
			DataResolverModule.getAndFetchItem(ResolveLocalUserIdResult)
			local Entry = Tbl[Key]
			
			if Entry then
				return Entry
			else
				local Computed1 = SignalsModule.createComputed(function(p11)
					-- upvalues: Computed (upval), Key (copy)
					local ComputedResult = Computed(p11)
					
					if not ComputedResult then
						return {}
					end
					local List = {}
					
					for _, Value in ComputedResult do
						if Value.presence and Value.presence.universeId == Key then
							table.insert(List, Value)
						end
					end
					return List
				end)
				Tbl[Key] = Computed1
				
				return Computed1
			end
		end,
		GetAllFriends = function()
			-- upvalues: LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), DataResolverModule3 (copy), Computed2 (copy), resolveLocalUserId (upval)
			local ResolveLocalUserIdResult: string = resolveLocalUserId(false)
			DataResolverModule3.getAndFetchItem(ResolveLocalUserIdResult)
			
			return Computed2
		end,
		GetAllFriendsStatus = function()
			-- upvalues: Computed3 (copy)
			return Computed3
		end,
		FetchMoreFriends = function()
			-- upvalues: LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), DataResolverModule3 (copy), DataStatus (upval), resolveLocalUserId (upval)
			local ResolveLocalUserIdResult: string = resolveLocalUserId(false)
			local CachedItem = DataResolverModule3.getCachedItem(ResolveLocalUserIdResult)
			local DataResult = CachedItem.data(false)
			
			if DataResult == nil or not DataResult.hasMore or DataResult.nextCursor == nil then return end
			if CachedItem.status(false) == DataStatus.NotReady then return end
			if not DataResolverModule3.isRequestInQueueOrInFlight(ResolveLocalUserIdResult) then
				DataResolverModule3.fetchItem(ResolveLocalUserIdResult)
			end
		end,
		RefetchAllFriends = function()
			-- upvalues: Flag (ref), DataResolverModule3 (copy), LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), resolveLocalUserId (upval)
			Flag = true
			local FetchItemFunction: (any) -> () = DataResolverModule3.fetchItem
			local ResolveLocalUserIdResult: string = resolveLocalUserId(false)
			FetchItemFunction(ResolveLocalUserIdResult)
		end,
		GetIsFriendWith = function(p11)
			-- upvalues: DataResolverModule1 (copy)
			return DataResolverModule1.getAndFetchItem(p11)
		end,
		UpdateIsFriendsWith = UpdateIsFriendsWith,
		GetFriendsCountByUserId = function(p11, p12)
			-- upvalues: DataResolverModule4 (copy)
			if p12 and p12.skipFetch then
				return DataResolverModule4.getCachedItem(p11)
			else
				return DataResolverModule4.getAndFetchItem(p11)
			end
		end,
		RefreshFriendsCountByUserId = function(p11)
			-- upvalues: DataResolverModule4 (copy)
			DataResolverModule4.fetchItem(p11)
		end,
		clear = function()
			-- upvalues: DataResolverModule (copy), DataResolverModule1 (copy), DataResolverModule3 (copy), DataResolverModule2 (copy), DataResolverModule4 (copy), Tbl (copy)
			DataResolverModule.clear()
			DataResolverModule1.clear()
			DataResolverModule3.clear()
			DataResolverModule2.clear()
			DataResolverModule4.clear()
			table.clear(Tbl)
		end,
		dispose = function()
			-- upvalues: DataResolverModule (copy), DataResolverModule1 (copy), DataResolverModule3 (copy), DataResolverModule2 (copy), DataResolverModule4 (copy), Tbl (copy), ObserveResult (ref)
			DataResolverModule.dispose()
			DataResolverModule1.dispose()
			DataResolverModule3.dispose()
			DataResolverModule2.dispose()
			DataResolverModule4.dispose()
			table.clear(Tbl)
			
			if ObserveResult then
				ObserveResult()
			end
		end,
		_fetchOnlineFriendsAsync = function(p11)
			-- upvalues: LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), RequestsModule (upval), applyGetOnlineFriendsResponseBody (copy), DataCacheModule (copy), resolveLocalUserId (upval)
			local ResolveLocalUserIdResult: string = resolveLocalUserId(false)
			return RequestsModule.GetOnlineFriends(ResolveLocalUserIdResult, p11):andThen(function(Result)
				-- upvalues: applyGetOnlineFriendsResponseBody (upval), DataCacheModule (upval), ResolveLocalUserIdResult (copy)
				DataCacheModule.replaceItems({
					[ResolveLocalUserIdResult] = applyGetOnlineFriendsResponseBody(Result)
				})
				
				return Result or { data = nil }
			end):catch(function(Err)
				error(Err)
			end)
		end,
		_getCachedFriendsPresences = function()
			-- upvalues: FFlagPresenceRefetchTelemetryEnabledModule (upval), LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), DataResolverModule (copy), GetResult (copy), resolveLocalUserId (upval)
			if not FFlagPresenceRefetchTelemetryEnabledModule then
				return nil
			end
			local ResolveLocalUserIdResult: string = resolveLocalUserId(false)
			local DataResult = DataResolverModule.getCachedItem(ResolveLocalUserIdResult).data(false)
			
			if DataResult == nil then
				return nil
			end
			local List = {}
			
			for _, Value in pairs(DataResult) do
				if Value then
					table.insert(List, {
						id = Value.id,
						presence = GetResult.GetPresenceByUserId(Value.id, { skipFetch = true }).data(false)
					})
				end
			end
			return List
		end,
		_getFetchedFriendIds = function()
			-- upvalues: FFlagPresenceRefetchTelemetryEnabledModule (upval), LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), DataResolverModule (copy), DataResolverModule3 (copy), resolveLocalUserId (upval)
			if not FFlagPresenceRefetchTelemetryEnabledModule then
				return nil
			end
			local ResolveLocalUserIdResult: string = resolveLocalUserId(false)
			local DataResult = DataResolverModule.getCachedItem(ResolveLocalUserIdResult).data(false)
			local DataResult1 = DataResolverModule3.getCachedItem(ResolveLocalUserIdResult).data(false)
			
			if DataResult == nil and DataResult1 == nil then
				return nil
			end
			local T = {}
			
			if DataResult1 then
				for _, Friend in DataResult1.friends do
					T[Friend.id] = true
				end
			end
			if DataResult then
				for _, Value in pairs(DataResult) do
					if Value then
						T[Value.id] = true
					end
				end
			end
			return T
		end,
		_updateFriendsPresences = function(List, p11, _)
			-- upvalues: normalizeStoredOnlineFriendRow (upval), NormalizePresenceRawDataModule (upval), GetResult (copy), DataCacheModule1 (copy), appendUserToAllFriends (copy), DataCacheModule3 (copy), DataCacheModule (copy), LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), updateOnlineFriendDependecies (copy), resolveLocalUserId (upval), normalizeId (upval)
			if not List then return end
			local p12 = p11 or {}
			local T = {}
			
			for _, Value in pairs(List) do
				local UserId = Value.userId
				local NormalizeIdResult = normalizeId(UserId)
				
				if NormalizeIdResult then
					T[NormalizeIdResult] = normalizeStoredOnlineFriendRow({
						id = NormalizeIdResult,
						sortScore = p12[NormalizeIdResult]
					})
					updateOnlineFriendDependecies(NormalizeIdResult, NormalizePresenceRawDataModule(Value))
				end
			end
			local UpdateItemFunction: (any, any) -> () = DataCacheModule.updateItem
			local ResolveLocalUserIdResult: string = resolveLocalUserId(false)
			UpdateItemFunction(ResolveLocalUserIdResult, T)
		end,
		GetFriendshipStatus = function(p13, p14)
			-- upvalues: DataResolverModule2 (copy)
			if p13 == "" then
				return nil
			elseif p14 and p14.skipFetch then
				return DataResolverModule2.getCachedItem(p13)
			else
				return DataResolverModule2.getAndFetchItem(p13)
			end
		end,
		UpdateFriendshipStatus = function(p13, FriendStatus)
			-- upvalues: DataCacheModule3 (copy), UpdateIsFriendsWith (copy)
			DataCacheModule3.replaceItem(p13, FriendStatus)
			UpdateIsFriendsWith(p13, FriendStatus == Enum.FriendStatus.Friend)
		end,
		RefetchFriendshipStatus = function(p13)
			-- upvalues: DataResolverModule2 (copy)
			if p13 ~= "" then
				DataResolverModule2.fetchItem(p13)
			end
		end,
		RequestFriendship = function(p13, p14, p15, p16)
			-- upvalues: RequestsModule (upval), DataCacheModule3 (copy), UpdateIsFriendsWith (copy)
			return (if p15 and p15.isContact then RequestsModule.RequestFriendshipFromContactId(p13, p16) else RequestsModule.RequestFriendshipFromUserId(p13, p14, p16)):andThen(function()
				-- upvalues: p13 (copy), DataCacheModule3 (upval), UpdateIsFriendsWith (upval)
				local FriendRequestSent = Enum.FriendStatus.FriendRequestSent
				DataCacheModule3.replaceItem(p13, FriendRequestSent)
				UpdateIsFriendsWith(p13, FriendRequestSent == Enum.FriendStatus.Friend)
			end):catch(function(Err)
				-- upvalues: p13 (copy), DataCacheModule3 (upval), UpdateIsFriendsWith (upval)
				if (if type(Err) == "table" then Err.firstErrorCode else nil) == 5 then
					local Friend = Enum.FriendStatus.Friend
					DataCacheModule3.replaceItem(p13, Friend)
					UpdateIsFriendsWith(p13, Friend == Enum.FriendStatus.Friend)
				else
					error(Err)
				end
			end)
		end,
		AcceptFriendRequest = function(p13)
			-- upvalues: RequestsModule (upval), DataCacheModule3 (copy), UpdateIsFriendsWith (copy)
			return RequestsModule.AcceptFriendRequestFromUserId(p13):andThen(function()
				-- upvalues: p13 (copy), DataCacheModule3 (upval), UpdateIsFriendsWith (upval)
				local Friend = Enum.FriendStatus.Friend
				DataCacheModule3.replaceItem(p13, Friend)
				UpdateIsFriendsWith(p13, Friend == Enum.FriendStatus.Friend)
			end):catch(function(Err)
				-- upvalues: p13 (copy), DataCacheModule3 (upval), UpdateIsFriendsWith (upval)
				if (if type(Err) == "table" then Err.firstErrorCode else nil) == 5 then
					local Friend = Enum.FriendStatus.Friend
					DataCacheModule3.replaceItem(p13, Friend)
					UpdateIsFriendsWith(p13, Friend == Enum.FriendStatus.Friend)
				else
					error(Err)
				end
			end)
		end,
		DeclineFriendRequest = function(p13)
			-- upvalues: RequestsModule (upval), DataCacheModule3 (copy), UpdateIsFriendsWith (copy)
			return RequestsModule.DeclineFriendRequestFromUserId(p13):andThen(function()
				-- upvalues: p13 (copy), DataCacheModule3 (upval), UpdateIsFriendsWith (upval)
				local NotFriend = Enum.FriendStatus.NotFriend
				DataCacheModule3.replaceItem(p13, NotFriend)
				UpdateIsFriendsWith(p13, NotFriend == Enum.FriendStatus.Friend)
			end)
		end,
		Unfriend = function(p13)
			-- upvalues: RequestsModule (upval), DataCacheModule3 (copy), UpdateIsFriendsWith (copy)
			return RequestsModule.UnfriendTargetUserId(p13):andThen(function()
				-- upvalues: p13 (copy), DataCacheModule3 (upval), UpdateIsFriendsWith (upval)
				local NotFriend = Enum.FriendStatus.NotFriend
				DataCacheModule3.replaceItem(p13, NotFriend)
				UpdateIsFriendsWith(p13, NotFriend == Enum.FriendStatus.Friend)
			end)
		end
	}
end