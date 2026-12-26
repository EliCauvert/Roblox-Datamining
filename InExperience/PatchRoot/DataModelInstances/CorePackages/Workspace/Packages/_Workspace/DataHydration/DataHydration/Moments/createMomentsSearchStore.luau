-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClientModule = require(Parent.HttpClient)
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local _ = require(DataHydration.DataHydrationTypes)
local DataHydrationUtilsModule = require(DataHydration.DataHydrationUtils)
local _ = require(script.Parent.MomentsStoreTypes)
local FetchSearchMomentsModule = require(script.Parent.Requests.fetchSearchMoments)
local PromiseModule = require(Parent.Promise)

return function(p1)
	-- upvalues: CreateDataCacheModule (copy), CreateDataResolverModule (copy), PromiseModule (copy), DataHydrationUtilsModule (copy), HttpClientModule (copy), FetchSearchMomentsModule (copy)
	local DataCacheModule = CreateDataCacheModule()
	local Count = 0
	local Flag = false
	local v1 = nil
	local DataResolverModule = CreateDataResolverModule({
		replaceItems = true,
		cache = DataCacheModule,
		fetchFn = function(_)
			-- upvalues: PromiseModule (upval)
			return PromiseModule.reject("Search results must be fetched through searchAsync")
		end
	})
	local T = {}
	
	local function cancelPendingRequests() --[[ Line: 37 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: T (ref)
		local T1 = T
		T = {}
		
		for i in T1 do
			i()
		end
	end
	
	local ObserveLocalPlayerUserIdResult = DataHydrationUtilsModule.observeLocalPlayerUserId(function()
		-- upvalues: Count (ref), v1 (ref), T (ref), DataResolverModule (copy), cancelPendingRequests (copy)
		Count += 1
		v1 = nil
		cancelPendingRequests()
		DataResolverModule.clear()
	end)
	
	return {
		searchAsync = function(p2, p3)
			-- upvalues: Flag (ref), v1 (ref), Count (ref), T (ref), DataResolverModule (copy), DataHydrationUtilsModule (upval), HttpClientModule (upval), FetchSearchMomentsModule (upval), p1 (copy), DataCacheModule (copy), cancelPendingRequests (copy)
			assert(not Flag, "Search store is disposed")
			local Enabled: boolean = p3 ~= nil and v1 == nil
			
			if Enabled then
				p3 = nil
			end
			if p3 == nil then
				Count += 1
				v1 = nil
				cancelPendingRequests()
				DataResolverModule.clear()
				v1 = p2
			else
				assert(p2 == v1, "A new query requires an empty search cursor")
			end
			local Count1: number = Count
			local LocalPlayerUserId = DataHydrationUtilsModule.getLocalPlayerUserId()
			local AsPromiseResult = HttpClientModule.asPromise(FetchSearchMomentsModule(p2, p3, p1))
			
			local function cancel()
				-- upvalues: AsPromiseResult (copy)
				AsPromiseResult:cancel()
			end
			
			T[cancel] = true
			local v2, v3 = AsPromiseResult:await()
			T[cancel] = nil
			
			if not v2 then
				if Enabled and Count1 == Count then
					v1 = nil
				end
				error(v3)
			end
			assert(not Flag and (Count1 == Count and LocalPlayerUserId == DataHydrationUtilsModule.getLocalPlayerUserId()), "Search request was superseded")
			v3.reset = if Enabled then true else nil
			local T1 = {}
			
			for _, Moment in v3.moments do
				T1[Moment.momentId] = Moment
			end
			DataCacheModule.replaceItems(T1)
			
			return v3
		end,
		getMoment = function(p4)
			-- upvalues: Flag (ref), DataResolverModule (copy)
			if Flag then
				return nil
			else
				return DataResolverModule.getCachedItem(p4).data(false)
			end
		end,
		dispose = function()
			-- upvalues: Flag (ref), Count (ref), T (ref), ObserveLocalPlayerUserIdResult (copy), DataResolverModule (copy), cancelPendingRequests (copy)
			if Flag then return end
			Flag = true
			Count += 1
			cancelPendingRequests()
			ObserveLocalPlayerUserIdResult()
			DataResolverModule.dispose()
		end
	}
end