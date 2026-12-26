-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local HttpClientModule = require(DataHydration.Parent.HttpClient)
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local _ = require(DataHydration.DataHydrationTypes)
local ResponseDecodersModule = require(script.Parent.responseDecoders)
local _ = require(script.Parent.types)
local Config = {
	default = "MODEL_TIER_DEFAULT",
	advanced = "MODEL_TIER_ADVANCED"
}

return function(p1)
	-- upvalues: CreateDataCacheModule (copy), CreateDataResolverModule (copy), HttpClientModule (copy), Config (copy), ResponseDecodersModule (copy)
	local DataCacheModule = CreateDataCacheModule(p1.ttlSeconds, p1.ttlSeconds)
	local T = {}
	local Flag = false
	local Str: string = if string.find(p1.quotaSummaryUrl, "?", 1, true) then "&" else "?"
	local DataResolverModule = CreateDataResolverModule({
		supportsMultiGet = false,
		replaceItems = true,
		ignoreResponsesAfterTimeout = true,
		cache = DataCacheModule,
		onBeforeClear = function()
			-- upvalues: T (ref)
			T = {}
		end,
		fetchFn = function(Text: string)
			-- upvalues: HttpClientModule (upval), p1 (copy), Str (copy), Config (upval), ResponseDecodersModule (upval)
			local Match, Match2 = string.match(Text, "^([^:]+):([^:]+)$")
			
			return HttpClientModule.asPromise(HttpClientModule.fetch({
				method = "GET",
				analyticsKey = "creator-credit.get-quota-summary",
				url = `{p1.quotaSummaryUrl}{Str}product={Match}&modelTier={Config[Match2]}`,
				network = p1.network,
				decode = ResponseDecodersModule.decodeTierQuotaSummary
			}))
		end
	})
	
	local function getKey(p2, p3): string --[[ Line: 58 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: Flag (ref), Config (upval)
		assert(not Flag, "Creator Credit tier store is disposed")
		assert(p2 == "PRODUCT_BUILD" or p2 == "PRODUCT_BUILD_IN_STUDIO", "Invalid quota product")
		assert(Config[p3] ~= nil, "Invalid model tier")
		
		return `{p2}:{p3}`
	end
	
	return {
		getTierQuotaSummary = function(p2, p3)
			-- upvalues: Flag (ref), Config (upval), p1 (copy), DataResolverModule (copy), T (ref), getKey (copy)
			local Key: string = getKey(p2, p3)
			
			if p1.getLocalPlayerUserId() == nil then
				return DataResolverModule.getCachedItem(Key)
			else
				T[Key] = true
				
				return DataResolverModule.getAndFetchItem(Key)
			end
		end,
		getTierQuotaSummarySignals = function(p2, p3)
			-- upvalues: DataResolverModule (copy), Flag (ref), Config (upval), getKey (copy)
			local GetCachedItemFunction = DataResolverModule.getCachedItem
			
			return GetCachedItemFunction(getKey(p2, p3))
		end,
		refreshTierQuotaSummary = function(p2, p3)
			-- upvalues: Flag (ref), Config (upval), p1 (copy), DataResolverModule (copy), T (ref), getKey (copy)
			local Key: string = getKey(p2, p3)
			
			if p1.getLocalPlayerUserId() == nil then
				return DataResolverModule.getCachedItem(Key)
			else
				T[Key] = true
				
				return DataResolverModule.fetchItem(Key)
			end
		end,
		invalidate = function()
			-- upvalues: T (ref), DataResolverModule (copy), p1 (copy)
			local T1 = T
			DataResolverModule.clear()
			
			if p1.getLocalPlayerUserId() ~= nil then
				T = T1
				
				for i in T1 do
					DataResolverModule.fetchItem(i)
				end
			end
		end,
		clear = DataResolverModule.clear,
		dispose = function()
			-- upvalues: Flag (ref), DataResolverModule (copy)
			if not Flag then
				Flag = true
				DataResolverModule.dispose()
			end
		end
	}
end