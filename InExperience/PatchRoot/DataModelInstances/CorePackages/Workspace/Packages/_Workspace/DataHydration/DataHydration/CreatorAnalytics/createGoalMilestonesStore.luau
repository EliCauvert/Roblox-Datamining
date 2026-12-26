-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local _ = require(DataHydration.Parent.HttpClient)
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local _ = require(DataHydration.DataHydrationTypes)
local FetchGoalMilestonesModule = require(script.Parent.fetchGoalMilestones)
local _ = require(script.Parent.GoalMilestonesTypes)

return function(p1)
	-- upvalues: CreateDataCacheModule (copy), CreateDataResolverModule (copy), FetchGoalMilestonesModule (copy)
	local p2 = p1 or {}
	local Data = { network = p2.network, baseUrl = p2.baseUrl }
	local DataResolverModule = CreateDataResolverModule({
		supportsMultiGet = false,
		replaceItems = true,
		cache = CreateDataCacheModule(p2.ttlSeconds),
		fetchFn = function(p3, _)
			-- upvalues: FetchGoalMilestonesModule (upval), Data (copy)
			return FetchGoalMilestonesModule(tonumber(p3), Data)
		end
	})
	
	return {
		getAndFetchGoalMilestones = function(p3)
			-- upvalues: DataResolverModule (copy)
			return (DataResolverModule.getAndFetchItem((tostring(p3))))
		end,
		clear = DataResolverModule.clear,
		dispose = DataResolverModule.dispose
	}
end