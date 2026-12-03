local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local CryoModule = require(Parent.Cryo)
local PromiseModule = require(Parent.Promise)
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local _ = require(DataHydration.DataHydrationTypes)
local DataHydrationUtilsModule = require(DataHydration.DataHydrationUtils)
local FetchPinnedOutfitModule = require(script.Parent.fetchPinnedOutfit)
local PinOutfitModule = require(script.Parent.pinOutfit)
local _ = require(script.Parent.PinnedOutfitStoreTypes)
local UnpinOutfitModule = require(script.Parent.unpinOutfit)
local GetLocalPlayerUserIdFunction = DataHydrationUtilsModule.getLocalPlayerUserId

return function(p1)
	-- upvalues: CreateDataCacheModule (copy), CreateDataResolverModule (copy), FetchPinnedOutfitModule (copy), GetLocalPlayerUserIdFunction (copy), PromiseModule (copy), CryoModule (copy), PinOutfitModule (copy), UnpinOutfitModule (copy)
	local P0 = p1 or {}
	local t = {}
	local DataCacheModule = CreateDataCacheModule()
	local DataResolverModule = CreateDataResolverModule({
		supportsMultiGet = false,
		replaceItems = true,
		supportsMutations = true,
		ignoreResponsesAfterTimeout = true,
		cache = DataCacheModule,
		onClear = function()
			-- upvalues: t (ref)
			local t1 = t
			t = {}
			
			for _, value in t1 do
				if value.promise ~= nil then
					value.promise:cancel()
				end
			end
		end,
		fetchFn = function(p2)
			-- upvalues: FetchPinnedOutfitModule (upval), P0 (copy)
			return FetchPinnedOutfitModule(p2, P0)
		end
	})
	
	local function writePinnedOutfit(Key, OutfitId, p2)
		-- upvalues: GetLocalPlayerUserIdFunction (upval), t (ref), PromiseModule (upval), DataResolverModule (copy), CryoModule (upval), DataCacheModule (copy)
		local LocalPlayerUserId = GetLocalPlayerUserIdFunction()
		local Entry = t[Key]
		
		if Entry ~= nil and Entry.userId == LocalPlayerUserId then
			return PromiseModule.reject("A pinned outfit write is already in flight for this universe")
		end
		if Entry ~= nil and Entry.promise ~= nil then
			Entry.promise:cancel()
		end
		local config = { userId = LocalPlayerUserId }
		t[Key] = config
		
		local function _(): boolean
			-- upvalues: t (upval), Key (copy), config (copy), GetLocalPlayerUserIdFunction (upval), LocalPlayerUserId (copy)
			return t[Key] == config and GetLocalPlayerUserIdFunction() == LocalPlayerUserId
		end
		
		local _ = function()
			-- upvalues: t (upval), Key (copy), config (copy), DataResolverModule (upval)
			if t[Key] == config then
				t[Key] = nil
				DataResolverModule.clearMutation(Key)
			end
		end
		
		local _ = function()
			-- upvalues: t (upval), Key (copy), config (copy), GetLocalPlayerUserIdFunction (upval), LocalPlayerUserId (copy), DataResolverModule (upval)
			local IsLocalPlayerUserIdMatch: boolean = t[Key] == config and GetLocalPlayerUserIdFunction() == LocalPlayerUserId
			
			if t[Key] == config then
				t[Key] = nil
				DataResolverModule.clearMutation(Key)
			end
			if IsLocalPlayerUserIdMatch then
				DataResolverModule.refetchItem(Key)
			end
		end
		
		DataResolverModule.setMutation(Key, {
			outfitId = if OutfitId == nil then CryoModule.None else OutfitId
		})
		local Promise = PromiseModule.try(p2):andThen(function()
			-- upvalues: t (upval), Key (copy), config (copy), GetLocalPlayerUserIdFunction (upval), LocalPlayerUserId (copy), DataCacheModule (upval), OutfitId (copy), DataResolverModule (upval)
			if t[Key] == config and GetLocalPlayerUserIdFunction() == LocalPlayerUserId then
				DataCacheModule.replaceItem(Key, { outfitId = OutfitId })
				
				if DataResolverModule.isRequestInQueueOrInFlight(Key) then
					DataResolverModule.refetchItem(Key)
				end
			end
			if t[Key] == config then
				t[Key] = nil
				DataResolverModule.clearMutation(Key)
			end
			return nil
		end, function(p3)
			-- upvalues: t (upval), Key (copy), config (copy), GetLocalPlayerUserIdFunction (upval), LocalPlayerUserId (copy), DataResolverModule (upval), PromiseModule (upval)
			local IsLocalPlayerUserIdMatch: boolean = t[Key] == config and GetLocalPlayerUserIdFunction() == LocalPlayerUserId
			
			if t[Key] == config then
				t[Key] = nil
				DataResolverModule.clearMutation(Key)
			end
			if IsLocalPlayerUserIdMatch then
				DataResolverModule.refetchItem(Key)
			end
			return PromiseModule.reject(p3)
		end)
		config.promise = Promise
		Promise:finally(function(Cancelled)
			-- upvalues: PromiseModule (upval), t (upval), Key (copy), config (copy), GetLocalPlayerUserIdFunction (upval), LocalPlayerUserId (copy), DataResolverModule (upval)
			if Cancelled == PromiseModule.Status.Cancelled then
				local IsLocalPlayerUserIdMatch: boolean = t[Key] == config and GetLocalPlayerUserIdFunction() == LocalPlayerUserId
				
				if t[Key] == config then
					t[Key] = nil
					DataResolverModule.clearMutation(Key)
				end
				if IsLocalPlayerUserIdMatch then
					DataResolverModule.refetchItem(Key)
				end
			end
		end)
		
		return Promise
	end
	
	return {
		getAndFetchPinnedOutfit = function(p2)
			-- upvalues: DataResolverModule (copy)
			return (DataResolverModule.getOptimisticAndFetchItem(p2))
		end,
		pinOutfit = function(p2, OutfitId)
			-- upvalues: writePinnedOutfit (copy), PinOutfitModule (upval), P0 (copy)
			return writePinnedOutfit(p2, OutfitId, function()
				-- upvalues: PinOutfitModule (upval), p2 (copy), OutfitId (copy), P0 (upval)
				return PinOutfitModule(p2, OutfitId, P0)
			end)
		end,
		unpinOutfit = function(p2, p3)
			-- upvalues: writePinnedOutfit (copy), UnpinOutfitModule (upval), P0 (copy)
			return writePinnedOutfit(p2, nil, function()
				-- upvalues: UnpinOutfitModule (upval), p2 (copy), p3 (copy), P0 (upval)
				return UnpinOutfitModule(p2, p3, P0)
			end)
		end,
		clear = DataResolverModule.clear,
		dispose = DataResolverModule.dispose
	}
end