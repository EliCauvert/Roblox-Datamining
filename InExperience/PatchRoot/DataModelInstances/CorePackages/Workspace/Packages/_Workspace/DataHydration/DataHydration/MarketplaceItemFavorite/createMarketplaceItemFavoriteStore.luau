-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.4ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local DiscoveryUtilsModule = require(Parent.DiscoveryUtils)
local _ = require(Parent.LuauPolyfill)
local LogResponseErrorFunction = DiscoveryUtilsModule.logResponseError
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local _ = require(DataHydration.DataHydrationTypes)
local _ = require(script.Parent.MarketplaceItemFavoriteStoreTypes)
local MarketplaceItemFavoriteUrlBuilderModule = require(script.Parent.MarketplaceItemFavoriteUrlBuilder)
local FetchMarketplaceItemFavoriteModule = require(script.Parent.fetchMarketplaceItemFavorite)
local RequestMarketplaceItemFavoriteUpdateModule = require(script.Parent.requestMarketplaceItemFavoriteUpdate)

local function getStatusCode(p1) --[[ Line: 37 | Recovered 1 call inlined by the compiler ]]
	return if type(p1) == "table" then p1.StatusCode else nil
end

return function(p1)
	-- upvalues: MarketplaceItemFavoriteUrlBuilderModule (copy), CreateDataCacheModule (copy), CreateDataResolverModule (copy), LogResponseErrorFunction (copy), FetchMarketplaceItemFavoriteModule (copy), RequestMarketplaceItemFavoriteUpdateModule (copy), getStatusCode (copy)
	local ItemType = p1.itemType
	local EndpointName = MarketplaceItemFavoriteUrlBuilderModule.getEndpointName(ItemType)
	local Tbl = {}
	local T = {}
	local DataCacheModule = CreateDataCacheModule()
	local DataResolverModule = CreateDataResolverModule({
		supportsMultiGet = false,
		supportsMutations = true,
		cache = DataCacheModule,
		logError = function(p2)
			-- upvalues: LogResponseErrorFunction (upval), EndpointName (copy)
			LogResponseErrorFunction(EndpointName, p2)
		end,
		onClear = function()
			-- upvalues: Tbl (copy)
			table.clear(Tbl)
		end,
		fetchFn = function(p2, _)
			-- upvalues: T (copy), FetchMarketplaceItemFavoriteModule (upval), ItemType (copy), DataCacheModule (copy)
			local Entry = T[p2]
			
			return FetchMarketplaceItemFavoriteModule(ItemType, p2):andThen(function(Result)
				-- upvalues: T (upval), p2 (copy), Entry (copy), DataCacheModule (upval)
				if T[p2] == Entry then
					return { isFavorited = Result.responseBody ~= nil }
				else
					return DataCacheModule.getItem(p2).data(false)
				end
			end)
		end
	})
	
	local function getServerFavorited(Key) --[[ Line: 77 | Recovered 5 calls inlined by the compiler ]]
		-- upvalues: DataCacheModule (copy)
		local DataResult = DataCacheModule.getItem(Key).data(false)
		
		return if DataResult then DataResult.isFavorited else nil
	end
	
	local function showFavoriteCount(Key, p2, IsFavorited) --[[ Line: 82 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: p1 (copy)
		local BaselineCount = p2.baselineCount
		
		if BaselineCount ~= nil and p1.setFavoriteCount ~= nil then
			p1.setFavoriteCount(Key, (math.max(0, BaselineCount + (if IsFavorited == p2.baselineFavorited then 0 elseif IsFavorited then 1 else -1))))
		end
	end
	
	local function finishToggle(Key, p2, p3)
		-- upvalues: Tbl (copy), DataResolverModule (copy), DataCacheModule (copy), p1 (copy), showFavoriteCount (copy), getServerFavorited (copy)
		Tbl[Key] = nil
		DataResolverModule.clearMutation(Key)
		local ServerFavorited = getServerFavorited(Key)
		
		if ServerFavorited == nil then return end
		showFavoriteCount(Key, p2, ServerFavorited)
		local OnSettled: (any) -> () = p2.callbacks and p2.callbacks.onSettled
		
		if p2.hasWritten and OnSettled then
			OnSettled({ type = p3, isFavorited = ServerFavorited })
		end
	end
	
	local Callback = nil
	
	local function continueToggle(Key, p2, p3) --[[ Line: 109 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: DataCacheModule (copy), finishToggle (copy), Callback (ref), getServerFavorited (copy)
		local Desired = p2.desired
		
		if Desired == getServerFavorited(Key) then
			finishToggle(Key, p2, p3)
		else
			Callback(Key, p2)
		end
	end
	
	Callback = function(p2, p3)
		-- upvalues: RequestMarketplaceItemFavoriteUpdateModule (upval), ItemType (copy), Tbl (copy), T (copy), DataCacheModule (copy), finishToggle (copy), Callback (ref), LogResponseErrorFunction (upval), EndpointName (copy), getServerFavorited (copy), getStatusCode (upval)
		local Desired = p3.desired
		p3.isWriting = true
		p3.hasWritten = true
		local OnWriteStart: (any) -> () = p3.callbacks and p3.callbacks.onWriteStart
		
		if OnWriteStart then
			OnWriteStart(Desired)
		end
		RequestMarketplaceItemFavoriteUpdateModule(ItemType, p2, Desired):andThen(function()
			-- upvalues: Tbl (upval), p2 (copy), p3 (copy), T (upval), DataCacheModule (upval), Desired (copy), finishToggle (upval), Callback (upval), getServerFavorited (upval)
			if Tbl[p2] ~= p3 then return end
			p3.isWriting = false
			T[p2] = (T[p2] or 0) + 1
			DataCacheModule.updateItem(p2, { isFavorited = Desired })
			local Desired1 = p3.desired
			
			if Desired1 == getServerFavorited(p2) then
				finishToggle(p2, p3, "success")
			else
				Callback(p2, p3)
			end
		end):catch(function(Err)
			-- upvalues: Tbl (upval), p2 (copy), p3 (copy), LogResponseErrorFunction (upval), EndpointName (upval), Desired (copy), finishToggle (upval), DataCacheModule (upval), Callback (upval), getServerFavorited (upval), getStatusCode (upval)
			if Tbl[p2] ~= p3 then return end
			p3.isWriting = false
			LogResponseErrorFunction(EndpointName, { StatusCode = getStatusCode(Err) })
			
			if p3.desired == Desired then
				finishToggle(p2, p3, "error")
				
				return
			end
			local Desired1 = p3.desired
			
			if Desired1 == getServerFavorited(p2) then
				finishToggle(p2, p3, "success")
			else
				Callback(p2, p3)
			end
		end)
	end
	
	return {
		getFavorite = function(p2)
			-- upvalues: DataResolverModule (copy)
			return DataResolverModule.getOptimisticCachedItem(p2)
		end,
		getAndFetchFavorite = function(p2)
			-- upvalues: DataResolverModule (copy)
			return DataResolverModule.getOptimisticAndFetchItem(p2)
		end,
		toggleFavorite = function(Key, Callbacks): boolean
			-- upvalues: DataResolverModule (copy), Tbl (copy), p1 (copy), DataCacheModule (copy), finishToggle (copy), Callback (ref), showFavoriteCount (copy), getServerFavorited (copy), continueToggle (copy)
			local DataResult = DataResolverModule.getOptimisticCachedItem(Key).data(false)
			
			if DataResult == nil then
				return false
			end
			local NoIsFavorited = not DataResult.isFavorited
			local Entry = Tbl[Key]
			
			if Entry == nil then
				Entry = {
					isWriting = false,
					hasWritten = false,
					desired = NoIsFavorited,
					baselineFavorited = DataResult.isFavorited,
					baselineCount = if p1.getFavoriteCount then p1.getFavoriteCount(Key) else nil,
					callbacks = Callbacks
				}
				Tbl[Key] = Entry
			else
				Entry.desired = NoIsFavorited
				
				if Callbacks then
					Entry.callbacks = Callbacks
				end
			end
			DataResolverModule.setMutation(Key, { isFavorited = NoIsFavorited })
			showFavoriteCount(Key, Entry, NoIsFavorited)
			if not Entry.isWriting then
				continueToggle(Key, Entry, "success")
			end
			return true
		end,
		updateItems = DataCacheModule.updateItems,
		clear = DataResolverModule.clear,
		dispose = DataResolverModule.dispose
	}
end