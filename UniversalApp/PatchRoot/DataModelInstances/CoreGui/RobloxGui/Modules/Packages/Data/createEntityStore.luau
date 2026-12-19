local Parent = script:FindFirstAncestor("Data").Parent
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local PromiseModule = require(Parent.Promise)
local CreateDataCacheModule = require(script.Parent.createDataCache)
local CreateDataResolverModule = require(script.Parent.createDataResolver)
local DataErrorsModule = require(script.Parent.Generated.DataErrors)
local Data = require(Parent.Host.createLogger)("Data")

local function noFetch()
	-- upvalues: PromiseModule (copy)
	return PromiseModule.resolve({})
end

local function _(List)
	local List1 = {}
	
	for _, value in List do
		table.insert(List1, (tostring(value)))
	end
	return List1
end

return function(p1, p2)
	-- upvalues: RuntimeHostModule (copy), CreateDataCacheModule (copy), noFetch (copy), CreateDataResolverModule (copy), Data (copy), DataErrorsModule (copy)
	local P1 = p1 or RuntimeHostModule.getRuntimeHost()
	local Resolver = p2.resolver or {}
	local Copy = if p2.cache then table.clone(p2.cache) else {}
	
	if Copy.shouldObserveLocalUser == nil then
		Copy.shouldObserveLocalUser = false
	end
	local DataCacheModule = CreateDataCacheModule(P1, Copy)
	local DataResolverModule = CreateDataResolverModule(P1, {
		cache = DataCacheModule,
		fetchData = p2.fetchData or noFetch,
		canMultiGet = Resolver.canMultiGet,
		queueProcessDelaySec = Resolver.queueProcessDelaySec,
		requestBatchSize = Resolver.requestBatchSize,
		requestTimeoutSec = Resolver.requestTimeoutSec,
		shouldIgnoreResponsesAfterTimeout = Resolver.shouldIgnoreResponsesAfterTimeout,
		shouldReplaceItems = Resolver.shouldReplaceItems,
		logError = Resolver.logError,
		onClear = Resolver.onClear,
		onBeforeClear = Resolver.onBeforeClear,
		canMutate = Resolver.canMutate,
		identity = p2.identity
	})
	local DataResolverModule1 = if Resolver.canMutate then DataResolverModule else nil
	local NormalizeFunction = p2.normalize
	
	local function withMutations()
		-- upvalues: DataResolverModule1 (copy), p2 (copy), Data (upval), DataErrorsModule (upval)
		if DataResolverModule1 == nil then
			local Message: string = `data store {p2.name}: optimistic reads and mutations need resolver.canMutate`
			Data.warning(Message, { name = p2.name })
			DataErrorsModule.report("mutations", Message, nil)
		end
		return DataResolverModule1
	end
	
	return {
		get = function(p3)
			-- upvalues: DataResolverModule (copy)
			return DataResolverModule.getCachedItem((tostring(p3)))
		end,
		getMany = function(List)
			-- upvalues: DataResolverModule (copy)
			local GetCachedItemsFunction = DataResolverModule.getCachedItems
			local List1 = {}
			
			for _, value in List do
				table.insert(List1, (tostring(value)))
			end
			return GetCachedItemsFunction(List1)
		end,
		getAndFetch = function(p3, p4, p5, p6)
			-- upvalues: DataResolverModule (copy)
			return DataResolverModule.getAndFetchItem(tostring(p3), p4, p5, p6)
		end,
		getAndFetchFields = function(p3, p4, p5)
			-- upvalues: DataResolverModule (copy)
			return DataResolverModule.getAndFetchItemForFields(tostring(p3), p4, p5)
		end,
		isFetched = function(p3)
			-- upvalues: DataCacheModule (copy)
			return DataCacheModule.isFetched((tostring(p3)))
		end,
		getAndFetchMany = function(List, p3, p4)
			-- upvalues: DataResolverModule (copy)
			local GetAndFetchItemsFunction = DataResolverModule.getAndFetchItems
			local List1 = {}
			
			for _, value in List do
				table.insert(List1, (tostring(value)))
			end
			return GetAndFetchItemsFunction(List1, p3, p4)
		end,
		fetch = function(p5, p6)
			-- upvalues: DataResolverModule (copy)
			return DataResolverModule.fetchItem(tostring(p5), p6)
		end,
		fetchMany = function(List, p5)
			-- upvalues: DataResolverModule (copy)
			local FetchItemsFunction = DataResolverModule.fetchItems
			local List1 = {}
			
			for _, value in List do
				table.insert(List1, (tostring(value)))
			end
			return FetchItemsFunction(List1, p5)
		end,
		refetch = function(p6)
			-- upvalues: DataResolverModule (copy)
			return DataResolverModule.refetchItemAsync((tostring(p6)))
		end,
		update = function(p6, p7, p8)
			-- upvalues: DataCacheModule (copy)
			DataCacheModule.updateItem(tostring(p6), p7, p8)
		end,
		updateMany = function(p6, p7)
			-- upvalues: DataCacheModule (copy)
			DataCacheModule.updateItems(p6, p7)
		end,
		fillMany = function(p6)
			-- upvalues: DataCacheModule (copy)
			DataCacheModule.fillItems(p6)
		end,
		replaceMany = function(p6)
			-- upvalues: DataCacheModule (copy)
			DataCacheModule.replaceItems(p6)
		end,
		getNormalized = function(p6)
			-- upvalues: DataResolverModule (copy), NormalizeFunction (copy)
			local CachedItem = DataResolverModule.getCachedItem((tostring(p6)))
			
			return if NormalizeFunction == nil then CachedItem else {
				data = function(p7)
					-- upvalues: CachedItem (copy), NormalizeFunction (copy)
					local DataResult = CachedItem.data(p7)
					
					return if DataResult == nil then nil else NormalizeFunction(DataResult)
				end,
				status = CachedItem.status
			}
		end,
		getOptimistic = function(p6)
			-- upvalues: withMutations (copy), DataResolverModule (copy)
			local WithMutationsResult = withMutations()
			
			return if WithMutationsResult == nil then DataResolverModule.getCachedItem((tostring(p6))) else WithMutationsResult.getOptimisticCachedItem((tostring(p6)))
		end,
		getOptimisticMany = function(List)
			-- upvalues: withMutations (copy), DataResolverModule (copy)
			local WithMutationsResult = withMutations()
			
			if WithMutationsResult == nil then
				local GetCachedItemsFunction = DataResolverModule.getCachedItems
				local List1 = {}
				
				for _, value in List do
					table.insert(List1, (tostring(value)))
				end
				return GetCachedItemsFunction(List1)
			else
				local GetOptimisticCachedItemsFunction = WithMutationsResult.getOptimisticCachedItems
				local List2 = {}
				
				for _, value1 in List do
					table.insert(List2, (tostring(value1)))
				end
				return GetOptimisticCachedItemsFunction(List2)
			end
		end,
		setMutation = function(p6, p7)
			-- upvalues: withMutations (copy)
			local WithMutationsResult = withMutations()
			
			if WithMutationsResult ~= nil then
				WithMutationsResult.setMutation(tostring(p6), p7)
			end
		end,
		clearMutation = function(p6)
			-- upvalues: withMutations (copy)
			local WithMutationsResult = withMutations()
			
			if WithMutationsResult ~= nil then
				WithMutationsResult.clearMutation((tostring(p6)))
			end
		end,
		commitMutation = function(p6)
			-- upvalues: withMutations (copy)
			local WithMutationsResult = withMutations()
			
			if WithMutationsResult ~= nil then
				WithMutationsResult.commitMutation((tostring(p6)))
			end
		end,
		release = function(p6)
			-- upvalues: DataResolverModule (copy)
			DataResolverModule.releaseItem((tostring(p6)))
		end,
		clear = DataResolverModule.clear,
		dispose = DataResolverModule.dispose,
		getAccountResetGeneration = DataResolverModule.getAccountResetGeneration
	}
end