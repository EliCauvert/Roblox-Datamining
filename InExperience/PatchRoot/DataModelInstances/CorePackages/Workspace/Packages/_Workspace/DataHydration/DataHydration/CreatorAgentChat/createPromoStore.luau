local DataHydration = script:FindFirstAncestor("DataHydration")
local HttpClientModule = require(DataHydration.Parent.HttpClient)
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local _ = require(DataHydration.DataHydrationTypes)
local _ = require(script.Parent.types)

return function(p1)
	-- upvalues: CreateDataCacheModule (copy), CreateDataResolverModule (copy), HttpClientModule (copy)
	local Tbl = {}
	
	local function _(p2)
		-- upvalues: Tbl (copy)
		local Promo = p2.promo
		
		if Promo == nil or Promo.seen or not Tbl[Promo.promoId] then
			return p2
		else
			local Copy = table.clone(Promo)
			Copy.seen = true
			
			return { promo = Copy }
		end
	end
	
	local DataCacheModule = CreateDataCacheModule()
	local DataResolverModule = CreateDataResolverModule({
		supportsMultiGet = false,
		replaceItems = true,
		cache = DataCacheModule,
		fetchFn = function()
			-- upvalues: HttpClientModule (upval), p1 (copy), Tbl (copy)
			return HttpClientModule.asPromise(p1.promoActive()):andThen(function(Result)
				-- upvalues: Tbl (upval)
				local config = { promo = Result.promo }
				local Promo = config.promo
				
				if Promo == nil or Promo.seen or not Tbl[Promo.promoId] then
					return config
				else
					local Copy = table.clone(Promo)
					Copy.seen = true
					
					return { promo = Copy }
				end
			end)
		end,
		onClear = function()
			-- upvalues: Tbl (copy)
			table.clear(Tbl)
		end
	})
	
	return {
		getActive = function()
			-- upvalues: DataResolverModule (copy)
			return DataResolverModule.getCachedItem("active")
		end,
		getAndFetchActive = function()
			-- upvalues: DataResolverModule (copy)
			return (DataResolverModule.getAndFetchItem("active"))
		end,
		refreshActive = function()
			-- upvalues: DataResolverModule (copy)
			return DataResolverModule.refetchItem("active")
		end,
		markSeen = function(PromoId)
			-- upvalues: Tbl (copy), DataResolverModule (copy), DataCacheModule (copy), p1 (copy)
			if PromoId == "" then return end
			Tbl[PromoId] = true
			local DataResult = DataResolverModule.getCachedItem("active").data(false)
			
			if DataResult ~= nil and DataResult.promo ~= nil and DataResult.promo.promoId == PromoId then
				local UpdateItemFunction: (any, any, any) -> () = DataCacheModule.updateItem
				local v1 = "active"
				local Promo = DataResult.promo
				local DataResult1 = nil
				
				if Promo == nil or Promo.seen or not Tbl[Promo.promoId] then
					DataResult1 = DataResult
				else
					local Copy = table.clone(Promo)
					Copy.seen = true
					DataResult1 = { promo = Copy }
				end
				UpdateItemFunction(v1, DataResult1, false)
			end
			p1.promoDismiss({ promoId = PromoId })
		end,
		getAccountGeneration = DataResolverModule.getAccountGeneration,
		dispose = DataResolverModule.dispose
	}
end