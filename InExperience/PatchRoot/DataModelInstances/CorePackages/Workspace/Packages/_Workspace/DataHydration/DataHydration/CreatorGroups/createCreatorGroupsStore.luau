-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local _ = require(DataHydration.Parent.HttpClient)
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local _ = require(DataHydration.DataHydrationTypes)
local FetchCreatorGroupsModule = require(script.Parent.fetchCreatorGroups)
local _ = require(script.Parent.CreatorGroupsStoreTypes)

return function(p1)
	-- upvalues: CreateDataCacheModule (copy), CreateDataResolverModule (copy), FetchCreatorGroupsModule (copy)
	local p2 = p1 or {}
	local DataResolverModule = CreateDataResolverModule({
		supportsMultiGet = false,
		replaceItems = true,
		cache = CreateDataCacheModule(),
		fetchFn = function(p3, _)
			-- upvalues: FetchCreatorGroupsModule (upval), p2 (copy)
			return FetchCreatorGroupsModule(p3, { network = p2.network, baseUrl = p2.baseUrl })
		end
	})
	
	return {
		getGroups = function(p3)
			-- upvalues: DataResolverModule (copy)
			return DataResolverModule.getCachedItem(p3)
		end,
		fetchGroups = function(p3)
			-- upvalues: DataResolverModule (copy)
			return DataResolverModule.fetchItem(p3)
		end,
		getAndFetchGroups = function(p3)
			-- upvalues: DataResolverModule (copy)
			return DataResolverModule.getAndFetchItem(p3)
		end,
		clear = DataResolverModule.clear,
		dispose = DataResolverModule.dispose
	}
end