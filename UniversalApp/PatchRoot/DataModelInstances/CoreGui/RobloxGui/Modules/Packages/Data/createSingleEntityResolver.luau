local RuntimeHostModule = require(script:FindFirstAncestor("Data").Parent.Host.RuntimeHost)
local CreateDataCacheModule = require(script.Parent.createDataCache)
local CreateDataResolverModule = require(script.Parent.createDataResolver)

return function(p1, Callback, p2)
	-- upvalues: RuntimeHostModule (copy), CreateDataCacheModule (copy), CreateDataResolverModule (copy)
	local P0 = p1 or RuntimeHostModule.getRuntimeHost()
	local Cache = p2 and p2.cache or {}
	local Resolver = p2 and p2.resolver or {}
	local DataCacheModule = CreateDataCacheModule(P0, {
		timeToLiveSec = Cache.timeToLiveSec,
		failedTimeToLiveSec = Cache.failedTimeToLiveSec,
		timeToLiveSecForItem = Cache.timeToLiveSecForItem
	})
	local DataResolverModule = CreateDataResolverModule(P0, {
		canMultiGet = false,
		cache = DataCacheModule,
		fetchData = function(p3, _)
			-- upvalues: Callback (copy)
			return Callback((tonumber(p3)))
		end,
		queueProcessDelaySec = Resolver.queueProcessDelaySec,
		requestTimeoutSec = Resolver.requestTimeoutSec,
		shouldReplaceItems = Resolver.shouldReplaceItems,
		logError = Resolver.logError,
		onClear = Resolver.onClear
	})
	
	return {
		cache = DataCacheModule,
		get = function(p3)
			-- upvalues: DataResolverModule (copy)
			return (DataResolverModule.getCachedItem((tostring(p3))))
		end,
		fetch = function(p3)
			-- upvalues: DataResolverModule (copy)
			return (DataResolverModule.fetchItem((tostring(p3))))
		end,
		refetch = function(p3)
			-- upvalues: DataResolverModule (copy)
			return (DataResolverModule.refetchItem((tostring(p3))))
		end,
		getAndFetch = function(p3)
			-- upvalues: DataResolverModule (copy)
			return (DataResolverModule.getAndFetchItem((tostring(p3))))
		end,
		update = function(p3, p4)
			-- upvalues: DataCacheModule (copy)
			DataCacheModule.updateItem(tostring(p3), p4)
		end,
		getAccountResetGeneration = DataResolverModule.getAccountResetGeneration,
		clear = DataResolverModule.clear,
		dispose = DataResolverModule.dispose
	}
end