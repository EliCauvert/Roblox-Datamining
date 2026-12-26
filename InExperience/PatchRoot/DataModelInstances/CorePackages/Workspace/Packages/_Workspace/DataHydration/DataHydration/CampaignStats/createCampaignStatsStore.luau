-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local _ = require(DataHydration.Parent.HttpClient)
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local _ = require(DataHydration.DataHydrationTypes)
local FetchCampaignStatsModule = require(script.Parent.fetchCampaignStats)
local _ = require(script.Parent.CampaignStatsTypes)

return function(p1)
	-- upvalues: CreateDataCacheModule (copy), CreateDataResolverModule (copy), FetchCampaignStatsModule (copy)
	local p2 = p1 or {}
	local Data = {
		network = p2.network,
		baseUrl = p2.baseUrl,
		nowMs = p2.nowMs
	}
	local DataCacheModule = CreateDataCacheModule(p2.ttlSeconds or 300)
	local DataResolverModule = CreateDataResolverModule({
		supportsMultiGet = false,
		replaceItems = true,
		cache = DataCacheModule,
		fetchFn = function(p3, _)
			-- upvalues: FetchCampaignStatsModule (upval), Data (copy)
			return FetchCampaignStatsModule.fetchCampaignStats(tonumber(p3), Data)
		end
	})
	
	return {
		getCampaignStats = function(p3)
			-- upvalues: DataResolverModule (copy)
			return DataResolverModule.getCachedItem((tostring(p3)))
		end,
		fetchCampaignStats = function(Number)
			-- upvalues: DataResolverModule (copy)
			return DataResolverModule.fetchItem((tostring(Number)))
		end,
		getAndFetchCampaignStats = function(p3, p4)
			-- upvalues: DataResolverModule (copy)
			return DataResolverModule.getAndFetchItem(tostring(p3), p4)
		end,
		isCampaignStatsRequestInQueueOrInFlight = function(p3)
			-- upvalues: DataResolverModule (copy)
			return DataResolverModule.isRequestInQueueOrInFlight((tostring(p3)))
		end,
		updateCampaignStats = function(p3, ByCampaign)
			-- upvalues: DataCacheModule (copy)
			DataCacheModule.replaceItem(tostring(p3), {
				byCampaign = ByCampaign,
				failedMetrics = {
					plays = false,
					adClicks = false,
					adViews = false,
					playtimeSeconds = false
				}
			})
		end,
		clear = DataResolverModule.clear,
		dispose = DataResolverModule.dispose
	}
end