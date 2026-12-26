-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local _ = require(DataHydration.Parent.HttpClient)
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local _ = require(DataHydration.DataHydrationTypes)
local FetchRatingDisplayModule = require(script.Parent.fetchRatingDisplay)
local _ = require(script.Parent.ExperienceGuidelinesStoreTypes)

local function toIds(List) --[[ Line: 18 | Recovered 1 call inlined by the compiler ]]
	local Buffer = table.create(#List)
	
	for i, Value in List do
		Buffer[i] = tostring(Value)
	end
	return Buffer
end

return function(p1)
	-- upvalues: CreateDataResolverModule (copy), CreateDataCacheModule (copy), FetchRatingDisplayModule (copy), toIds (copy)
	local DataResolverModule = CreateDataResolverModule({
		queueProcessDelaySec = 0,
		replaceItems = true,
		ignoreResponsesAfterTimeout = true,
		cache = CreateDataCacheModule(),
		fetchFn = function(List)
			-- upvalues: FetchRatingDisplayModule (upval), p1 (copy)
			local Numbers = {}
			
			for i in List do
				table.insert(Numbers, (tonumber(i)))
			end
			return FetchRatingDisplayModule.fetchBatchRatingDisplay(Numbers, p1)
		end
	})
	
	return {
		getRatingDisplay = function(p2)
			-- upvalues: DataResolverModule (copy)
			return (DataResolverModule.getCachedItem((tostring(p2))))
		end,
		getAndFetchRatingDisplay = function(p2)
			-- upvalues: DataResolverModule (copy)
			return (DataResolverModule.getAndFetchItem((tostring(p2))))
		end,
		getAndFetchRatingDisplays = function(p2)
			-- upvalues: DataResolverModule (copy), toIds (upval)
			local GetAndFetchItemsFunction = DataResolverModule.getAndFetchItems
			return GetAndFetchItemsFunction(toIds(p2))
		end,
		fetchRatingDisplay = function(p2)
			-- upvalues: DataResolverModule (copy)
			return (DataResolverModule.fetchItem((tostring(p2))))
		end,
		getAccountResetGeneration = DataResolverModule.getAccountResetGeneration,
		clear = DataResolverModule.clear,
		dispose = DataResolverModule.dispose
	}
end