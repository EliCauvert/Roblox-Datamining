-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local _ = require(DataHydration.Parent.HttpClient)
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local _ = require(DataHydration.DataHydrationTypes)
local FetchAdCampaignsModule = require(script.Parent.fetchAdCampaigns)
local _ = require(script.Parent.AdCampaignsTypes)

return function(p1)
	-- upvalues: CreateDataCacheModule (copy), CreateDataResolverModule (copy), FetchAdCampaignsModule (copy)
	local p2 = p1 or {}
	local Data = { network = p2.network, baseUrl = p2.baseUrl }
	local DataCacheModule = CreateDataCacheModule(p2.ttlSeconds or 300)
	local DataResolverModule = CreateDataResolverModule({
		supportsMultiGet = false,
		replaceItems = true,
		cache = DataCacheModule,
		fetchFn = function(_, _)
			-- upvalues: FetchAdCampaignsModule (upval), Data (copy)
			return FetchAdCampaignsModule.fetchAdCampaigns(Data)
		end
	})
	
	return {
		getAdCampaigns = function()
			-- upvalues: DataResolverModule (copy)
			return DataResolverModule.getCachedItem("0")
		end,
		fetchAdCampaigns = function()
			-- upvalues: DataResolverModule (copy)
			return DataResolverModule.fetchItem("0")
		end,
		getAndFetchAdCampaigns = function()
			-- upvalues: DataResolverModule (copy)
			return DataResolverModule.getAndFetchItem("0")
		end,
		isAdCampaignsRequestInQueueOrInFlight = function()
			-- upvalues: DataResolverModule (copy)
			return DataResolverModule.isRequestInQueueOrInFlight("0")
		end,
		updateAdCampaigns = function(p3)
			-- upvalues: DataCacheModule (copy)
			DataCacheModule.replaceItem("0", p3)
		end,
		clear = DataResolverModule.clear,
		dispose = DataResolverModule.dispose
	}
end