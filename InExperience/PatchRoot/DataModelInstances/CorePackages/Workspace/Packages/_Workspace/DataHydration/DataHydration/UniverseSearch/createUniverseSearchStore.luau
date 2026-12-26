-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local HttpService = game:GetService("HttpService")
local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local CryoModule = require(Parent.Cryo)
local _ = require(Parent.HttpClient)
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local _ = require(DataHydration.DataHydrationTypes)
local FetchUniverseSearchModule = require(script.Parent.fetchUniverseSearch)
local _ = require(script.Parent.UniverseSearchStoreTypes)

local function paramsKey(Input)
	-- upvalues: HttpService (copy)
	return HttpService:JSONEncode(Input)
end

return function(p1)
	-- upvalues: CryoModule (copy), CreateDataCacheModule (copy), CreateDataResolverModule (copy), FetchUniverseSearchModule (copy), HttpService (copy)
	local p2 = p1 or {}
	local Inputs = {}
	local T = {}
	local JoinResults = {}
	
	local function applyItemPatches(Result)
		-- upvalues: JoinResults (ref), CryoModule (upval)
		local Data = Result.data
		
		if Data == nil or next(JoinResults) == nil then
			return Result
		end
		local Flag = false
		local Buffer = table.create(#Data)
		
		for i, Entry in Data do
			local JoinResult = JoinResults[Entry.id]
			
			if JoinResult == nil then
				Buffer[i] = Entry
			else
				Flag = true
				Buffer[i] = CryoModule.Dictionary.join(Entry, JoinResult)
			end
		end
		if Flag then
			return CryoModule.Dictionary.join(Result, { data = Buffer })
		else
			return Result
		end
	end
	
	local DataCacheModule = CreateDataCacheModule()
	local DataResolverModule = CreateDataResolverModule({
		supportsMultiGet = false,
		cache = DataCacheModule,
		fetchFn = function(p3, _)
			-- upvalues: Inputs (ref), FetchUniverseSearchModule (upval), p2 (copy), applyItemPatches (copy)
			return FetchUniverseSearchModule(Inputs[p3], { network = p2.network, baseUrl = p2.baseUrl }):andThen(applyItemPatches)
		end
	})
	
	return {
		getSearch = function(Input)
			-- upvalues: HttpService (upval), Inputs (ref), DataResolverModule (copy)
			local Json = HttpService:JSONEncode(Input)
			Inputs[Json] = Input
			
			return DataResolverModule.getCachedItem(Json)
		end,
		fetchSearch = function(Input)
			-- upvalues: HttpService (upval), Inputs (ref), DataResolverModule (copy)
			local Json = HttpService:JSONEncode(Input)
			Inputs[Json] = Input
			
			return DataResolverModule.fetchItem(Json)
		end,
		refreshSearch = function(Input)
			-- upvalues: HttpService (upval), Inputs (ref), T (ref), DataCacheModule (copy), FetchUniverseSearchModule (upval), p2 (copy), applyItemPatches (copy)
			local Json = HttpService:JSONEncode(Input)
			Inputs[Json] = Input
			local A = (T[Json] or 0) + 1
			T[Json] = A
			DataCacheModule.resetFailedItem(Json)
			
			return FetchUniverseSearchModule(Input, { network = p2.network, baseUrl = p2.baseUrl }):andThen(applyItemPatches):andThen(function(Result)
				-- upvalues: T (upval), Json (copy), A (copy), DataCacheModule (upval)
				if T[Json] == A then
					DataCacheModule.replaceItem(Json, Result)
				end
				return Result
			end):catch(function(Err)
				-- upvalues: T (upval), Json (copy), A (copy), DataCacheModule (upval)
				if T[Json] == A then
					DataCacheModule.markItemsAsFailed({ Json })
				end
				error(Err)
			end)
		end,
		getAndFetchSearch = function(Input)
			-- upvalues: HttpService (upval), Inputs (ref), DataResolverModule (copy)
			local Json = HttpService:JSONEncode(Input)
			Inputs[Json] = Input
			
			return DataResolverModule.getAndFetchItem(Json)
		end,
		updateSearchItem = function(Key, p3)
			-- upvalues: JoinResults (ref), CryoModule (upval), Inputs (ref), DataResolverModule (copy), applyItemPatches (copy), DataCacheModule (copy)
			JoinResults[Key] = CryoModule.Dictionary.join(JoinResults[Key] or {}, p3)
			
			for Input in Inputs do
				local DataResult = DataResolverModule.getCachedItem(Input).data(false)
				
				if DataResult ~= nil then
					local ApplyItemPatchesResult = applyItemPatches(DataResult)
					
					if ApplyItemPatchesResult ~= DataResult then
						DataCacheModule.updateItem(Input, ApplyItemPatchesResult)
					end
				end
			end
		end,
		invalidateAll = function()
			-- upvalues: Inputs (ref), T (ref), DataResolverModule (copy)
			Inputs = {}
			T = {}
			DataResolverModule.clear()
		end,
		dispose = function()
			-- upvalues: Inputs (ref), T (ref), JoinResults (ref), DataResolverModule (copy)
			Inputs = {}
			T = {}
			JoinResults = {}
			DataResolverModule.dispose()
		end
	}
end