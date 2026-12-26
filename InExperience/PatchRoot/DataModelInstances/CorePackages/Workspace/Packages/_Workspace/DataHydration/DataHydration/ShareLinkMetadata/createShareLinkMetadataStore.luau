-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local _ = require(DataHydration.Parent.HttpClient)
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local _ = require(DataHydration.DataHydrationTypes)
local FetchShareLinkMetadataModule = require(script.Parent.fetchShareLinkMetadata)
local _ = require(script.Parent.ShareLinkMetadataStoreTypes)

return function(p1)
	-- upvalues: CreateDataCacheModule (copy), CreateDataResolverModule (copy), FetchShareLinkMetadataModule (copy)
	local p2 = p1 or {}
	local T = {}
	local DataResolverModule = CreateDataResolverModule({
		supportsMultiGet = false,
		replaceItems = true,
		cache = CreateDataCacheModule(p2.ttlSeconds, p2.failedTtlSeconds),
		logError = p2.logError,
		fetchFn = function(p3, _)
			-- upvalues: T (ref), FetchShareLinkMetadataModule (upval), p2 (copy)
			local Entry = T[p3]
			
			if Entry == nil then
				error(`Missing link type for {p3}`)
			end
			return FetchShareLinkMetadataModule(p3, Entry, { network = p2.network, baseUrl = p2.baseUrl })
		end
	})
	
	local function setLinkType(Key, p4)
		-- upvalues: T (ref)
		T[Key] = p4
		
		return Key
	end
	
	return {
		getShareLinkMetadata = DataResolverModule.getCachedItem,
		fetchShareLinkMetadata = function(Key, p4)
			-- upvalues: DataResolverModule (copy), T (ref)
			local FetchItemFunction = DataResolverModule.fetchItem
			T[Key] = p4
			
			return FetchItemFunction(Key)
		end,
		getAndFetchShareLinkMetadata = function(Key, p4)
			-- upvalues: DataResolverModule (copy), T (ref)
			local GetAndFetchItemFunction = DataResolverModule.getAndFetchItem
			T[Key] = p4
			
			return GetAndFetchItemFunction(Key)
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