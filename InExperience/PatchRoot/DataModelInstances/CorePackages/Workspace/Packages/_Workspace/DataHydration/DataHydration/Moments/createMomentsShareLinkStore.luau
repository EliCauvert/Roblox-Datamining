-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local HttpClientModule = require(DataHydration.Parent.HttpClient)
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local _ = require(DataHydration.DataHydrationTypes)
local _ = require(script.Parent.MomentsStoreTypes)
local FetchShareLinkModule = require(script.Parent.Requests.fetchShareLink)

local function shouldRefreshCachedShareLink(p1): boolean
	return p1 == nil
end

return function(p1)
	-- upvalues: CreateDataCacheModule (copy), CreateDataResolverModule (copy), HttpClientModule (copy), FetchShareLinkModule (copy), shouldRefreshCachedShareLink (copy)
	local p2 = p1 or {}
	local T = {}
	local T1 = {}
	local T2 = {}
	local DataResolverModule = CreateDataResolverModule({
		supportsMultiGet = false,
		replaceItems = true,
		cache = CreateDataCacheModule(),
		fetchFn = function(MomentId, _)
			-- upvalues: HttpClientModule (upval), FetchShareLinkModule (upval), T2 (ref), T (ref), T1 (ref), p2 (copy)
			return HttpClientModule.asPromise(FetchShareLinkModule({
				momentId = MomentId,
				feedItemId = T2[MomentId],
				description = T[MomentId],
				title = T1[MomentId]
			}, p2.network))
		end
	})
	
	local function setRequestParams(Key, p3, p4, p5) --[[ Line: 46 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: T (ref), T1 (ref), T2 (ref)
		T[Key] = p3
		T1[Key] = p4
		T2[Key] = p5
		
		return Key
	end
	
	return {
		getCachedShareLink = function(p3)
			-- upvalues: DataResolverModule (copy)
			return DataResolverModule.getCachedItem(p3)
		end,
		fetchShareLink = function(Key, p3, p4, p5)
			-- upvalues: DataResolverModule (copy), T (ref), T1 (ref), T2 (ref), setRequestParams (copy)
			local FetchItemFunction = DataResolverModule.fetchItem
			
			return FetchItemFunction(setRequestParams(Key, p3, p4, p5))
		end,
		getAndFetchShareLink = function(Key, p3, p4, p5)
			-- upvalues: DataResolverModule (copy), T (ref), T1 (ref), T2 (ref), shouldRefreshCachedShareLink (upval), setRequestParams (copy)
			local GetAndFetchItemFunction = DataResolverModule.getAndFetchItem
			
			return GetAndFetchItemFunction(setRequestParams(Key, p3, p4, p5), shouldRefreshCachedShareLink)
		end,
		clear = function()
			-- upvalues: T (ref), T1 (ref), T2 (ref), DataResolverModule (copy)
			T = {}
			T1 = {}
			T2 = {}
			DataResolverModule.clear()
		end,
		dispose = function()
			-- upvalues: T (ref), T1 (ref), T2 (ref), DataResolverModule (copy)
			T = {}
			T1 = {}
			T2 = {}
			DataResolverModule.dispose()
		end
	}
end