-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpService = game:GetService("HttpService")
local PromiseModule = require(Parent.Promise)
local HttpClientModule = require(Parent.HttpClient)
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local _ = require(DataHydration.DataHydrationTypes)
local _ = require(script.Parent.MomentsStoreTypes)
local FetchTrendingMomentsModule = require(script.Parent.Requests.fetchTrendingMoments)

local function paramsKey(MomentsSessionId, p1)
	-- upvalues: HttpService (copy)
	return HttpService:JSONEncode({
		momentsSessionId = MomentsSessionId,
		hasCursor = p1 ~= nil,
		cursor = p1 or ""
	})
end

return function(p1)
	-- upvalues: CreateDataCacheModule (copy), CreateDataResolverModule (copy), PromiseModule (copy), HttpClientModule (copy), FetchTrendingMomentsModule (copy), HttpService (copy)
	local p2 = p1 or {}
	local T = {}
	local DataResolverModule = CreateDataResolverModule({
		supportsMultiGet = false,
		replaceItems = true,
		cache = CreateDataCacheModule(),
		fetchFn = function(p3, _)
			-- upvalues: T (ref), PromiseModule (upval), HttpClientModule (upval), FetchTrendingMomentsModule (upval), p2 (copy)
			local Entry = T[p3]
			
			if Entry == nil then
				return PromiseModule.reject(`Missing trending moments request params for {p3}`)
			else
				return HttpClientModule.asPromise(FetchTrendingMomentsModule(Entry.momentsSessionId, Entry.cursor, p2.network))
			end
		end
	})
	
	local function setParams(MomentsSessionId, Cursor) --[[ Line: 56 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: HttpService (upval), T (ref)
		local Json = HttpService:JSONEncode({
			momentsSessionId = MomentsSessionId,
			hasCursor = Cursor ~= nil,
			cursor = Cursor or ""
		})
		T[Json] = { momentsSessionId = MomentsSessionId, cursor = Cursor }
		
		return Json
	end
	
	return {
		getTrending = function(p4, p5, p6)
			-- upvalues: HttpClientModule (upval), FetchTrendingMomentsModule (upval), p2 (copy)
			return HttpClientModule.asPromise(FetchTrendingMomentsModule(p4, p5, p2.network, p6))
		end,
		getCachedTrending = function(MomentsSessionId, Cursor)
			-- upvalues: DataResolverModule (copy), HttpService (upval), T (ref), setParams (copy)
			local GetCachedItemFunction = DataResolverModule.getCachedItem
			
			return GetCachedItemFunction(setParams(MomentsSessionId, Cursor))
		end,
		fetchTrending = function(MomentsSessionId, Cursor)
			-- upvalues: DataResolverModule (copy), HttpService (upval), T (ref), setParams (copy)
			local FetchItemFunction = DataResolverModule.fetchItem
			
			return FetchItemFunction(setParams(MomentsSessionId, Cursor))
		end,
		getAndFetchTrending = function(MomentsSessionId, Cursor)
			-- upvalues: DataResolverModule (copy), HttpService (upval), T (ref), setParams (copy)
			local GetAndFetchItemFunction = DataResolverModule.getAndFetchItem
			
			return GetAndFetchItemFunction(setParams(MomentsSessionId, Cursor))
		end,
		clear = function()
			-- upvalues: T (ref), DataResolverModule (copy)
			T = {}
			DataResolverModule.clear()
		end,
		dispose = function()
			-- upvalues: T (ref), DataResolverModule (copy)
			T = {}
			DataResolverModule.dispose()
		end
	}
end