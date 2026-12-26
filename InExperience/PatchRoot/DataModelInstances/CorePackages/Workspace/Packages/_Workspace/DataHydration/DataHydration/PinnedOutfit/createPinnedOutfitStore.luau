-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.3ms ]]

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
	local p2 = p1 or {}
	local T = {}
	local DataCacheModule = CreateDataCacheModule()
	local DataResolverModule = CreateDataResolverModule({
		supportsMultiGet = false,
		replaceItems = true,
		supportsMutations = true,
		ignoreResponsesAfterTimeout = true,
		cache = DataCacheModule,
		onClear = function()
			-- upvalues: T (ref)
			local T1 = T
			T = {}
			
			for _, Value in T1 do
				if Value.promise ~= nil then
					Value.promise:cancel()
				end
			end
		end,
		fetchFn = function(p3)
			-- upvalues: FetchPinnedOutfitModule (upval), p2 (copy)
			return FetchPinnedOutfitModule(p3, p2)
		end
	})
	
	local function writePinnedOutfit(Key, OutfitId, p3)
		-- upvalues: GetLocalPlayerUserIdFunction (upval), T (ref), PromiseModule (upval), DataResolverModule (copy), CryoModule (upval), DataCacheModule (copy)
		local LocalPlayerUserId = GetLocalPlayerUserIdFunction()
		local Entry = T[Key]
		
		if Entry ~= nil and Entry.userId == LocalPlayerUserId then
			return PromiseModule.reject("A pinned outfit write is already in flight for this universe")
		end
		if Entry ~= nil and Entry.promise ~= nil then
			Entry.promise:cancel()
		end
		local Data = { userId = LocalPlayerUserId }
		T[Key] = Data
		
		local function isCurrent(): boolean --[[ Line: 79 | Recovered 4 calls inlined by the compiler ]]
			-- upvalues: T (upval), Key (copy), Data (copy), GetLocalPlayerUserIdFunction (upval), LocalPlayerUserId (copy)
			return T[Key] == Data and GetLocalPlayerUserIdFunction() == LocalPlayerUserId
		end
		
		local function release() --[[ Line: 84 | Recovered 4 calls inlined by the compiler ]]
			-- upvalues: T (upval), Key (copy), Data (copy), DataResolverModule (upval)
			if T[Key] == Data then
				T[Key] = nil
				DataResolverModule.clearMutation(Key)
			end
		end
		
		local function rollBack() --[[ Line: 92 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: T (upval), Key (copy), Data (copy), GetLocalPlayerUserIdFunction (upval), LocalPlayerUserId (copy), DataResolverModule (upval), release (copy), isCurrent (copy)
			local IsCurrent: boolean = isCurrent()
			release()
			if IsCurrent then
				DataResolverModule.refetchItem(Key)
			end
		end
		
		DataResolverModule.setMutation(Key, {
			outfitId = if OutfitId == nil then CryoModule.None else OutfitId
		})
		local Promise = PromiseModule.try(p3):andThen(function()
			-- upvalues: T (upval), Key (copy), Data (copy), GetLocalPlayerUserIdFunction (upval), LocalPlayerUserId (copy), DataCacheModule (upval), OutfitId (copy), DataResolverModule (upval), release (copy), isCurrent (copy)
			if isCurrent() then
				DataCacheModule.replaceItem(Key, { outfitId = OutfitId })
				
				if DataResolverModule.isRequestInQueueOrInFlight(Key) then
					DataResolverModule.refetchItem(Key)
				end
			end
			release()
			return nil
		end, function(p4)
			-- upvalues: T (upval), Key (copy), Data (copy), GetLocalPlayerUserIdFunction (upval), LocalPlayerUserId (copy), DataResolverModule (upval), PromiseModule (upval), release (copy), isCurrent (copy), rollBack (copy)
			rollBack()
			return PromiseModule.reject(p4)
		end)
		Data.promise = Promise
		Promise:finally(function(Cancelled)
			-- upvalues: PromiseModule (upval), T (upval), Key (copy), Data (copy), GetLocalPlayerUserIdFunction (upval), LocalPlayerUserId (copy), DataResolverModule (upval), release (copy), isCurrent (copy), rollBack (copy)
			if Cancelled == PromiseModule.Status.Cancelled then
				rollBack()
			end
		end)
		
		return Promise
	end
	
	return {
		getAndFetchPinnedOutfit = function(p3)
			-- upvalues: DataResolverModule (copy)
			return (DataResolverModule.getOptimisticAndFetchItem(p3))
		end,
		pinOutfit = function(p3, OutfitId)
			-- upvalues: writePinnedOutfit (copy), PinOutfitModule (upval), p2 (copy)
			return writePinnedOutfit(p3, OutfitId, function()
				-- upvalues: PinOutfitModule (upval), p3 (copy), OutfitId (copy), p2 (upval)
				return PinOutfitModule(p3, OutfitId, p2)
			end)
		end,
		unpinOutfit = function(p3, p4)
			-- upvalues: writePinnedOutfit (copy), UnpinOutfitModule (upval), p2 (copy)
			return writePinnedOutfit(p3, nil, function()
				-- upvalues: UnpinOutfitModule (upval), p3 (copy), p4 (copy), p2 (upval)
				return UnpinOutfitModule(p3, p4, p2)
			end)
		end,
		clear = DataResolverModule.clear,
		dispose = DataResolverModule.dispose
	}
end