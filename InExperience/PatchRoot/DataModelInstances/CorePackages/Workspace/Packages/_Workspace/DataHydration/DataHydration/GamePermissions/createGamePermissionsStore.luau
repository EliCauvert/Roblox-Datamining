-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local _ = require(DataHydration.Parent.HttpClient)
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local _ = require(DataHydration.DataHydrationTypes)
local FetchGamePermissionsModule = require(script.Parent.fetchGamePermissions)
local _ = require(script.Parent.GamePermissionsStoreTypes)

return function(p1)
	-- upvalues: CreateDataCacheModule (copy), CreateDataResolverModule (copy), FetchGamePermissionsModule (copy)
	local p2 = p1 or {}
	local DataResolverModule = CreateDataResolverModule({
		supportsMultiGet = false,
		replaceItems = true,
		cache = CreateDataCacheModule(),
		fetchFn = function(p3, _)
			-- upvalues: FetchGamePermissionsModule (upval), p2 (copy)
			return FetchGamePermissionsModule.fetchUniversePermissions(tonumber(p3), { network = p2.network, baseUrl = p2.baseUrl })
		end
	})
	
	return {
		fetchUniversePermissions = function(Number)
			-- upvalues: DataResolverModule (copy)
			return DataResolverModule.fetchItem((tostring(Number)))
		end,
		getAndFetchUniversePermissions = function(p3)
			-- upvalues: DataResolverModule (copy)
			return DataResolverModule.getAndFetchItem((tostring(p3)))
		end,
		clear = DataResolverModule.clear,
		dispose = DataResolverModule.dispose
	}
end