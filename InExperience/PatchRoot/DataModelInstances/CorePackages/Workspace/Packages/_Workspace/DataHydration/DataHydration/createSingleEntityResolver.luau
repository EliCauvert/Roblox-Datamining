-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local _ = require(DataHydration.DataHydrationTypes)
local T = {}
local T1 = {}

return function(Callback, p1)
	-- upvalues: T (copy), T1 (copy), CreateDataCacheModule (copy), CreateDataResolverModule (copy)
	local Cache = p1 and p1.cache or T
	local Resolver = p1 and p1.resolver or T1
	local DataCacheModule = CreateDataCacheModule(Cache.ttlSeconds, Cache.failedTtlSeconds, { ttlSecondsForItem = Cache.ttlSecondsForItem })
	local DataResolverModule = CreateDataResolverModule({
		supportsMultiGet = false,
		cache = DataCacheModule,
		fetchFn = function(p2, _)
			-- upvalues: Callback (copy)
			return Callback((tonumber(p2)))
		end,
		queueProcessDelaySec = Resolver.queueProcessDelaySec,
		requestTimeoutSec = Resolver.requestTimeoutSec,
		replaceItems = Resolver.replaceItems,
		logError = Resolver.logError,
		onClear = Resolver.onClear
	})
	
	return {
		cache = DataCacheModule,
		get = function(p2)
			-- upvalues: DataResolverModule (copy)
			return DataResolverModule.getCachedItem((tostring(p2)))
		end,
		fetch = function(p2)
			-- upvalues: DataResolverModule (copy)
			return DataResolverModule.fetchItem((tostring(p2)))
		end,
		refetch = function(p2)
			-- upvalues: DataResolverModule (copy)
			return DataResolverModule.refetchItem((tostring(p2)))
		end,
		getAndFetch = function(p2)
			-- upvalues: DataResolverModule (copy)
			return DataResolverModule.getAndFetchItem((tostring(p2)))
		end,
		update = function(p2, p3)
			-- upvalues: DataCacheModule (copy)
			DataCacheModule.updateItem(tostring(p2), p3)
		end,
		getAccountResetGeneration = DataResolverModule.getAccountResetGeneration,
		clear = DataResolverModule.clear,
		dispose = DataResolverModule.dispose
	}
end