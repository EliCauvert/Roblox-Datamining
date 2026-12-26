-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.8ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpService = game:GetService("HttpService")
local PromiseModule = require(Parent.Promise)
local HttpClientModule = require(Parent.HttpClient)
local SignalsModule = require(Parent.Signals)
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local _ = require(DataHydration.DataHydrationTypes)
local _ = require(script.Parent.MomentsStoreTypes)
local FetchUserMomentsModule = require(script.Parent.Requests.fetchUserMoments)

local function paramsKey(TargetUserId, p1)
	-- upvalues: HttpService (copy)
	return HttpService:JSONEncode({
		targetUserId = TargetUserId,
		hasCursor = p1 ~= nil,
		cursor = p1 or ""
	})
end

return function(p1)
	-- upvalues: CreateDataCacheModule (copy), CreateDataResolverModule (copy), PromiseModule (copy), HttpClientModule (copy), FetchUserMomentsModule (copy), HttpService (copy), SignalsModule (copy)
	local p2 = p1 or {}
	local T = {}
	local AsPromiseResults = {}
	local TargetUserIds = {}
	local DataResolverModule = CreateDataResolverModule({
		supportsMultiGet = false,
		replaceItems = true,
		cache = CreateDataCacheModule(),
		fetchFn = function(p3, _)
			-- upvalues: T (ref), PromiseModule (upval), HttpClientModule (upval), FetchUserMomentsModule (upval), p2 (copy)
			local Entry = T[p3]
			
			if Entry == nil then
				return PromiseModule.reject(`Missing user moments request params for {p3}`)
			else
				return HttpClientModule.asPromise(FetchUserMomentsModule(Entry.targetUserId, Entry.cursor, p2.network))
			end
		end
	})
	
	local function setParams(TargetUserId, Cursor) --[[ Line: 57 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: HttpService (upval), T (ref)
		local Json = HttpService:JSONEncode({
			targetUserId = TargetUserId,
			hasCursor = Cursor ~= nil,
			cursor = Cursor or ""
		})
		T[Json] = { targetUserId = TargetUserId, cursor = Cursor }
		
		return Json
	end
	
	local function getCachedUserMoments(TargetUserId, Cursor)
		-- upvalues: DataResolverModule (copy), HttpService (upval), T (ref), setParams (copy)
		local GetCachedItemFunction = DataResolverModule.getCachedItem
		
		return GetCachedItemFunction(setParams(TargetUserId, Cursor))
	end
	
	local function fetchUserMomentsItem(TargetUserId, Cursor)
		-- upvalues: DataResolverModule (copy), HttpService (upval), T (ref), setParams (copy)
		local FetchItemFunction = DataResolverModule.fetchItem
		
		return FetchItemFunction(setParams(TargetUserId, Cursor))
	end
	
	local function getAndFetchUserMoments(TargetUserId, Cursor)
		-- upvalues: DataResolverModule (copy), HttpService (upval), T (ref), setParams (copy)
		local GetAndFetchItemFunction = DataResolverModule.getAndFetchItem
		
		return GetAndFetchItemFunction(setParams(TargetUserId, Cursor))
	end
	
	local function getUserMoments(TargetUserId, p4)
		-- upvalues: HttpService (upval), AsPromiseResults (ref), HttpClientModule (upval), FetchUserMomentsModule (upval), p2 (copy), TargetUserIds (ref)
		local Json = HttpService:JSONEncode({
			targetUserId = TargetUserId,
			hasCursor = p4 ~= nil,
			cursor = p4 or ""
		})
		local AsPromiseResult = AsPromiseResults[Json]
		
		if AsPromiseResult == nil then
			local AsPromiseResult1 = HttpClientModule.asPromise(FetchUserMomentsModule(TargetUserId, p4, p2.network))
			AsPromiseResults[Json] = AsPromiseResult1
			TargetUserIds[Json] = TargetUserId
			AsPromiseResult1:catch(function()
				-- upvalues: AsPromiseResults (upval), Json (copy), TargetUserIds (upval)
				AsPromiseResults[Json] = nil
				TargetUserIds[Json] = nil
			end)
			
			return AsPromiseResult1
		else
			return AsPromiseResult
		end
	end
	
	local function getFreshUserMoments(p4, p5)
		-- upvalues: HttpClientModule (upval), FetchUserMomentsModule (upval), p2 (copy)
		return HttpClientModule.asPromise(FetchUserMomentsModule(p4, p5, p2.network))
	end
	
	local Signal, Signal2 = SignalsModule.createSignal(0)
	local Signal1, Signal2_1 = SignalsModule.createSignal({})
	
	return {
		getUserMoments = getUserMoments,
		getFreshUserMoments = getFreshUserMoments,
		getCachedUserMoments = getCachedUserMoments,
		fetchUserMoments = fetchUserMomentsItem,
		getAndFetchUserMoments = getAndFetchUserMoments,
		evictUserMoments = function(p4)
			-- upvalues: TargetUserIds (ref), AsPromiseResults (ref)
			for i, TargetUserId in TargetUserIds do
				if TargetUserId == p4 then
					AsPromiseResults[i] = nil
					TargetUserIds[i] = nil
				end
			end
		end,
		invalidateUser = function(p5)
			-- upvalues: TargetUserIds (ref), AsPromiseResults (ref), Signal2 (copy), Signal (copy)
			for i, TargetUserId in TargetUserIds do
				if TargetUserId == p5 then
					AsPromiseResults[i] = nil
					TargetUserIds[i] = nil
				end
			end
			Signal2(Signal(false) + 1)
		end,
		getUserMomentsVersion = Signal,
		getPendingUserMoments = Signal1,
		prependPendingUserMoment = function(Key, Moment, StartedAtClock)
			-- upvalues: Signal1 (copy), Signal2_1 (copy)
			local Copy = table.clone(Signal1(false))
			local Copy1 = table.clone(Copy[Key] or {})
			table.insert(Copy1, 1, { moment = Moment, startedAtClock = StartedAtClock })
			Copy[Key] = Copy1
			Signal2_1(Copy)
		end,
		removePendingUserMoment = function(Key, MomentId)
			-- upvalues: Signal1 (copy), Signal2_1 (copy)
			local Copy = table.clone(Signal1(false))
			local Entry = Copy[Key]
			
			if Entry == nil then return end
			local List = {}
			
			for _, Value in Entry do
				if Value.moment.momentId ~= MomentId then
					table.insert(List, Value)
				end
			end
			Copy[Key] = if #List > 0 then List else nil
			Signal2_1(Copy)
		end,
		resolvePendingUserMoment = function(Key, MomentId, PublishedMoment): boolean
			-- upvalues: Signal1 (copy), Signal2_1 (copy)
			local Copy = table.clone(Signal1(false))
			local Tbl = Copy[Key] or {}
			local v1 = nil
			local FeedItemId = PublishedMoment.recommendationMetadata.feedItemId
			
			for i, Value in Tbl do
				if Value.moment.momentId == MomentId then
					v1 = i
				elseif Value.publishedMoment ~= nil then
					local PublishedMoment1 = Value.publishedMoment
					
					if PublishedMoment1.momentId == PublishedMoment.momentId or FeedItemId ~= nil and FeedItemId ~= "" and PublishedMoment1.recommendationMetadata.feedItemId == FeedItemId then
						return false
					end
				end
			end
			if v1 == nil or Tbl[v1].status == "Moderated" then
				return false
			else
				local Copy1 = table.clone(Tbl)
				local Copy2 = table.clone(Tbl[v1])
				Copy2.publishedMoment = PublishedMoment
				Copy1[v1] = Copy2
				Copy[Key] = Copy1
				Signal2_1(Copy)
				
				return true
			end
		end,
		setPendingUserMomentStatus = function(Key, MomentId, Status): boolean
			-- upvalues: Signal1 (copy), Signal2_1 (copy)
			local SignalResultEntry = Signal1(false)[Key]
			
			if SignalResultEntry == nil then
				return false
			end
			for i, Value in SignalResultEntry do
				if Value.moment.momentId == MomentId then
					if Value.publishedMoment == nil and Value.status ~= "Moderated" then
						local Copy = table.clone(Signal1(false))
						local Copy1 = table.clone(SignalResultEntry)
						local Copy2 = table.clone(Value)
						Copy2.status = Status
						Copy1[i] = Copy2
						Copy[Key] = Copy1
						Signal2_1(Copy)
						
						return true
					else
						return false
					end
				end
			end
			return false
		end,
		setPendingUserMomentCorrelationId = function(Key, MomentId, CorrelationId): boolean
			-- upvalues: Signal1 (copy), Signal2_1 (copy)
			local SignalResultEntry = Signal1(false)[Key]
			
			if SignalResultEntry == nil then
				return false
			end
			for i, Value in SignalResultEntry do
				if Value.moment.momentId == MomentId then
					local Copy = table.clone(Signal1(false))
					local Copy1 = table.clone(SignalResultEntry)
					local Copy2 = table.clone(Value)
					Copy2.correlationId = CorrelationId
					Copy1[i] = Copy2
					Copy[Key] = Copy1
					Signal2_1(Copy)
					
					return true
				end
			end
			return false
		end,
		clear = function()
			-- upvalues: Signal2_1 (copy), T (ref), AsPromiseResults (ref), TargetUserIds (ref), DataResolverModule (copy)
			Signal2_1({})
			T = {}
			AsPromiseResults = {}
			TargetUserIds = {}
			DataResolverModule.clear()
		end,
		dispose = function()
			-- upvalues: Signal2_1 (copy), T (ref), AsPromiseResults (ref), TargetUserIds (ref), DataResolverModule (copy)
			Signal2_1({})
			T = {}
			AsPromiseResults = {}
			TargetUserIds = {}
			DataResolverModule.dispose()
		end
	}
end