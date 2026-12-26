-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local _ = require(DataHydration.DataHydrationTypes)
local FetchAdCampaignToolCallStatusModule = require(script.Parent.fetchAdCampaignToolCallStatus)
local _ = require(script.Parent.AdCampaignToolCallStatusStoreTypes)

local function cacheKey(p1, Text): string --[[ Line: 21 | Recovered 3 calls inlined by the compiler ]]
	return tostring(p1) .. ":" .. Text
end

local function parseCacheKey(Text: string)
	local FoundAt: number? = string.find(Text, ":", 1, true)
	assert(FoundAt ~= nil, "Invalid ad campaign tool-call status cache key")
	local Number: number? = tonumber((string.sub(Text, 1, FoundAt - 1)))
	local Segment = string.sub(Text, FoundAt + 1)
	assert(Number ~= nil and (Number > 0 and Segment ~= ""), "Invalid ad campaign tool-call status cache key")
	
	return Number, Segment
end

return function(p1)
	-- upvalues: FetchAdCampaignToolCallStatusModule (copy), CreateDataCacheModule (copy), CreateDataResolverModule (copy), cacheKey (copy)
	local p2 = p1 or {}
	local FetchToolCallStatus = p2.fetchToolCallStatus or FetchAdCampaignToolCallStatusModule
	local DataResolverModule = CreateDataResolverModule({
		supportsMultiGet = false,
		replaceItems = true,
		cache = CreateDataCacheModule(p2.ttlSeconds or 300),
		fetchFn = function(Text: string, _)
			-- upvalues: FetchToolCallStatus (copy)
			local FoundAt: number? = string.find(Text, ":", 1, true)
			assert(FoundAt ~= nil, "Invalid ad campaign tool-call status cache key")
			local Number: number? = tonumber((string.sub(Text, 1, FoundAt - 1)))
			local Segment = string.sub(Text, FoundAt + 1)
			assert(Number ~= nil and (Number > 0 and Segment ~= ""), "Invalid ad campaign tool-call status cache key")
			
			return FetchToolCallStatus(Segment, Number)
		end
	})
	
	return {
		getToolCallStatus = function(p3, p4)
			-- upvalues: DataResolverModule (copy), cacheKey (upval)
			return DataResolverModule.getCachedItem(cacheKey(p3, p4))
		end,
		fetchToolCallStatus = function(p3, p4)
			-- upvalues: DataResolverModule (copy), cacheKey (upval)
			return DataResolverModule.fetchItem(cacheKey(p3, p4))
		end,
		getAndFetchToolCallStatus = function(p3, p4)
			-- upvalues: DataResolverModule (copy), cacheKey (upval)
			return DataResolverModule.getAndFetchItem(cacheKey(p3, p4))
		end,
		clear = DataResolverModule.clear,
		dispose = DataResolverModule.dispose
	}
end