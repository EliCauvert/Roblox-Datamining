-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 12.4ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local _ = require(Parent.HttpClient)
local PromiseModule = require(Parent.Promise)
local FFlagBuildExperienceMonetizationManageKindsModule = require(DataHydration.Flags.FFlagBuildExperienceMonetizationManageKinds)
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local CreateSingleEntityResolverModule = require(DataHydration.createSingleEntityResolver)
local DataHydrationUtilsModule = require(DataHydration.DataHydrationUtils)
local _ = require(DataHydration.DataHydrationTypes)
local GetGamePassConfigStoreModule = require(DataHydration.GamePassConfig.getGamePassConfigStore)
local _ = require(DataHydration.GamePassConfig.GamePassConfigTypes)
local FetchMonetizationOptionsModule = require(script.Parent.fetchMonetizationOptions)
local _ = require(script.Parent.MonetizationOptionsTypes)
local Frozen = table.freeze({
	errorMessage = "The local user changed while the bulk Game Pass request was running"
})

local function updateEntryPoint(Tbl, IsEnabled)
	local Copy = table.clone(Tbl)
	local EntryPoints = {}
	local Flag = false
	
	for _, Value in Tbl.entryPoints or {} do
		local Copy1 = table.clone(Value)
		
		if Copy1.name == "InExperienceGlobalIconEnabled" then
			Copy1.isEnabled = IsEnabled
			Flag = true
		end
		table.insert(EntryPoints, Copy1)
	end
	if not Flag then
		table.insert(EntryPoints, {
			name = "InExperienceGlobalIconEnabled",
			isEnabled = IsEnabled
		})
	end
	Copy.entryPoints = EntryPoints
	
	return Copy
end

return function(p1)
	-- upvalues: DataHydrationUtilsModule (copy), Frozen (copy), PromiseModule (copy), CreateSingleEntityResolverModule (copy), FetchMonetizationOptionsModule (copy), CreateDataCacheModule (copy), CreateDataResolverModule (copy), updateEntryPoint (copy), GetGamePassConfigStoreModule (copy), FFlagBuildExperienceMonetizationManageKindsModule (copy)
	local p2 = p1 or {}
	
	local function logError(p3, p4)
		-- upvalues: p2 (copy)
		if p2.logError ~= nil then
			p2.logError(p3, p4)
			
			return
		end
		if typeof(p4) == "table" then
			warn(`[MonetizationOptions] {p3} request failed (responseCode={tostring(p4.responseCode)}): {tostring(p4.errorMessage)}`)
		else
			warn(`[MonetizationOptions] {p3} request failed: {tostring(p4)}`)
		end
	end
	
	local Data = {
		network = p2.network,
		readNetwork = p2.readNetwork,
		mutatingNetwork = p2.mutatingNetwork,
		baseUrl = p2.baseUrl,
		groupsBaseUrl = p2.groupsBaseUrl
	}
	local GetLocalPlayerUserId = p2.getLocalPlayerUserId or DataHydrationUtilsModule.getLocalPlayerUserId
	local Flag = false
	local Generation = 0
	local Callback = (p2.observeLocalPlayerUserId or DataHydrationUtilsModule.observeLocalPlayerUserId)(function()
		-- upvalues: Generation (ref)
		Generation += 1
	end)
	
	local function captureMutationToken()
		-- upvalues: GetLocalPlayerUserId (copy), Generation (ref)
		local LocalPlayerUserId = GetLocalPlayerUserId()
		
		if LocalPlayerUserId == nil then
			return nil, {
				outcome = "failed",
				errorMessage = "A signed-in local user is required for bulk Game Pass mutations."
			}
		else
			return { generation = Generation, userId = LocalPlayerUserId }, nil
		end
	end
	
	local function isTokenCurrent(p3): boolean --[[ Line: 128 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Flag (ref), Generation (ref), GetLocalPlayerUserId (copy)
		return not Flag and (p3.generation == Generation and p3.userId == GetLocalPlayerUserId())
	end
	
	local function isShopQueueCurrent(p3): boolean --[[ Line: 131 | Recovered 6 calls inlined by the compiler ]]
		-- upvalues: Flag (ref), Generation (ref), GetLocalPlayerUserId (copy)
		return not Flag and (p3.generation == Generation and p3.userId == GetLocalPlayerUserId())
	end
	
	local function bulkFetchOptions(p3)
		-- upvalues: Data (copy), Flag (ref), Generation (ref), GetLocalPlayerUserId (copy), isTokenCurrent (copy)
		return {
			network = Data.network,
			readNetwork = Data.readNetwork,
			mutatingNetwork = Data.mutatingNetwork,
			baseUrl = Data.baseUrl,
			groupsBaseUrl = Data.groupsBaseUrl,
			isRequestCurrent = function(): boolean
				-- upvalues: p3 (copy), Flag (upval), Generation (upval), GetLocalPlayerUserId (upval), isTokenCurrent (upval)
				return isTokenCurrent(p3)
			end
		}
	end
	
	local function guardBulkGamePassResult(p3, Promise)
		-- upvalues: Flag (ref), Generation (ref), GetLocalPlayerUserId (copy), Frozen (upval), isTokenCurrent (copy)
		return Promise:andThen(function(Result)
			-- upvalues: p3 (copy), Flag (upval), Generation (upval), GetLocalPlayerUserId (upval), Frozen (upval), isTokenCurrent (upval)
			if isTokenCurrent(p3) then
				return Result
			end
			local Data = { errors = Result.errors, results = {} }
			
			for _, Result1 in Result.results do
				local Copy = table.clone(Result1)
				
				if Result1.status ~= "failed" then
					Copy.status = "unverified"
					Copy.reason = "session_changed"
					Copy.config = nil
					Copy.error = Frozen
				end
				table.insert(Data.results, Copy)
			end
			return Data
		end)
	end
	
	local function runBulkGamePassMutation(p4, Callback)
		-- upvalues: Data (copy), captureMutationToken (copy), PromiseModule (upval), bulkFetchOptions (copy), Flag (ref), Generation (ref), GetLocalPlayerUserId (copy), Frozen (upval)
		if #p4 == 0 then
			return Callback(Data), nil
		end
		local CaptureMutationTokenResult, CaptureMutationTokenResult2 = captureMutationToken()
		
		if CaptureMutationTokenResult == nil then
			return PromiseModule.reject(CaptureMutationTokenResult2), nil
		else
			return Callback((bulkFetchOptions(CaptureMutationTokenResult))):andThen(function(Result)
				-- upvalues: CaptureMutationTokenResult (copy), Flag (upval), Generation (upval), GetLocalPlayerUserId (upval), Frozen (upval)
				if isTokenCurrent(CaptureMutationTokenResult) then
					return Result
				end
				local Data = { errors = Result.errors, results = {} }
				
				for _, Result1 in Result.results do
					local Copy = table.clone(Result1)
					
					if Result1.status ~= "failed" then
						Copy.status = "unverified"
						Copy.reason = "session_changed"
						Copy.config = nil
						Copy.error = Frozen
					end
					table.insert(Data.results, Copy)
				end
				return Data
			end), CaptureMutationTokenResult
		end
	end
	
	local Tbl = {}
	local Tbl1 = {}
	local SingleEntityResolverModule = CreateSingleEntityResolverModule(function(p5)
		-- upvalues: FetchMonetizationOptionsModule (upval), Data (copy)
		return FetchMonetizationOptionsModule.getManagedPricing(p5, Data)
	end, {
		resolver = {
			replaceItems = true,
			logError = function(p5)
				-- upvalues: logError (copy)
				logError("managed_pricing", p5)
			end
		}
	})
	local SingleEntityResolverModule1 = CreateSingleEntityResolverModule(function(p5)
		-- upvalues: FetchMonetizationOptionsModule (upval), Data (copy)
		return FetchMonetizationOptionsModule.listShops(p5, Data)
	end, {
		resolver = {
			replaceItems = true,
			logError = function(p5)
				-- upvalues: logError (copy)
				logError("shops", p5)
			end
		}
	})
	local DataResolverModule = CreateDataResolverModule({
		supportsMultiGet = false,
		replaceItems = true,
		cache = CreateDataCacheModule(),
		logError = function(p5)
			-- upvalues: logError (copy)
			logError("permission", p5)
		end,
		fetchFn = function(p5, _)
			-- upvalues: Tbl (copy), FetchMonetizationOptionsModule (upval), Data (copy)
			local Entry = Tbl[p5]
			assert(Entry ~= nil, "Permission context must be set before fetching")
			
			return FetchMonetizationOptionsModule.getMonetizationPermission(Entry.universeId, Entry.creatorType, Entry.creatorTargetId, Data)
		end
	})
	
	local function permissionKey(UniverseId, CreatorType, CreatorTargetId): string --[[ Line: 229 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Tbl (copy)
		local Text: string = `{UniverseId}:{CreatorType}:{CreatorTargetId or 0}`
		Tbl[Text] = {
			universeId = UniverseId,
			creatorType = CreatorType,
			creatorTargetId = CreatorTargetId
		}
		
		return Text
	end
	
	local function readBackShops(p5, p6, p7)
		-- upvalues: Tbl1 (copy), Flag (ref), Generation (ref), GetLocalPlayerUserId (copy), PromiseModule (upval), FetchMonetizationOptionsModule (upval), Data (copy), SingleEntityResolverModule1 (copy), logError (copy), isShopQueueCurrent (copy)
		if p7 == nil or Tbl1[p5] == p7 and isShopQueueCurrent(p7) then
			return FetchMonetizationOptionsModule.listShops(p5, Data):andThen(function(Result)
				-- upvalues: p7 (copy), Tbl1 (upval), p5 (copy), Flag (upval), Generation (upval), GetLocalPlayerUserId (upval), PromiseModule (upval), SingleEntityResolverModule1 (upval), isShopQueueCurrent (upval)
				if p7 == nil or Tbl1[p5] == p7 and isShopQueueCurrent(p7) then
					SingleEntityResolverModule1.update(p5, Result)
					
					return Result
				else
					return PromiseModule.reject({ kind = "unverified", error = "Shop write was reset" })
				end
			end):catch(function(Err)
				-- upvalues: p7 (copy), Tbl1 (upval), p5 (copy), Flag (upval), Generation (upval), GetLocalPlayerUserId (upval), PromiseModule (upval), logError (upval), SingleEntityResolverModule1 (upval), p6 (copy)
				if p7 ~= nil and (Tbl1[p5] ~= p7 or (Flag or (p7.generation ~= Generation or p7.userId ~= GetLocalPlayerUserId()))) then
					return PromiseModule.reject({ kind = "unverified", error = Err })
				end
				logError("shops_readback", Err)
				
				if p7 == nil or not p7.overlapped then
					return p6
				end
				if Tbl1[p5] == p7 then
					SingleEntityResolverModule1.cache.markItemsAsFailed({ (tostring(p5)) })
				end
				return PromiseModule.reject({ kind = "unverified", error = Err })
			end)
		else
			return PromiseModule.reject({
				kind = "unverified",
				error = "Shop write session changed"
			})
		end
	end
	
	local function performShopGlobalIcon(Key, IsEnabled, p5)
		-- upvalues: Tbl1 (copy), Flag (ref), Generation (ref), GetLocalPlayerUserId (copy), PromiseModule (upval), SingleEntityResolverModule1 (copy), FetchMonetizationOptionsModule (upval), Data (copy), updateEntryPoint (upval), readBackShops (copy), isShopQueueCurrent (copy)
		if Tbl1[Key] ~= p5 or (Flag or (p5.generation ~= Generation or p5.userId ~= GetLocalPlayerUserId())) then
			return PromiseModule.reject({ kind = "unverified", error = "Shop write was reset" })
		end
		local DataResult = SingleEntityResolverModule1.get(Key).data(false)
		local Shops = if DataResult == nil then nil else DataResult.shops
		local Shop = if Shops == nil then nil else Shops[1]
		
		if Shop == nil then
			return FetchMonetizationOptionsModule.createShop(Key, IsEnabled, Data):andThen(function(Result)
				-- upvalues: updateEntryPoint (upval), IsEnabled (copy), Tbl1 (upval), Key (copy), p5 (copy), Flag (upval), Generation (upval), GetLocalPlayerUserId (upval), PromiseModule (upval), SingleEntityResolverModule1 (upval), readBackShops (upval), isShopQueueCurrent (upval)
				local Data = {
					shops = {
						(updateEntryPoint({ shopId = Result.shopId, entryPoints = {} }, IsEnabled))
					}
				}
				
				if Tbl1[Key] == p5 and isShopQueueCurrent(p5) then
					SingleEntityResolverModule1.update(Key, Data)
					
					return readBackShops(Key, Data, p5)
				else
					return PromiseModule.reject({ kind = "unverified", error = "Shop write was reset" })
				end
			end, function(p6)
				-- upvalues: Tbl1 (upval), Key (copy), p5 (copy), Flag (upval), Generation (upval), GetLocalPlayerUserId (upval), PromiseModule (upval), isShopQueueCurrent (upval)
				if Tbl1[Key] == p5 and isShopQueueCurrent(p5) then
					return PromiseModule.reject(p6)
				else
					return PromiseModule.reject({ kind = "unverified", error = p6 })
				end
			end)
		else
			local ShopDataMustExistBeforeAnOptimisticUpdate = assert(DataResult, "Shop data must exist before an optimistic update")
			local Copy = table.clone(ShopDataMustExistBeforeAnOptimisticUpdate.shops or {})
			Copy[1] = updateEntryPoint(Shop, IsEnabled)
			local Data1 = { shops = Copy }
			SingleEntityResolverModule1.update(Key, Data1)
			
			return FetchMonetizationOptionsModule.setShopGlobalIcon(Shop.shopId, IsEnabled, Data):andThen(function()
				-- upvalues: p5 (copy), Flag (upval), Generation (upval), GetLocalPlayerUserId (upval), PromiseModule (upval), readBackShops (upval), Key (copy), Data1 (copy), isShopQueueCurrent (upval)
				if isShopQueueCurrent(p5) then
					return readBackShops(Key, Data1, p5)
				else
					return PromiseModule.reject({
						kind = "unverified",
						error = "Shop write session changed"
					})
				end
			end, function(p6)
				-- upvalues: Tbl1 (upval), Key (copy), p5 (copy), Flag (upval), Generation (upval), GetLocalPlayerUserId (upval), PromiseModule (upval), SingleEntityResolverModule1 (upval), ShopDataMustExistBeforeAnOptimisticUpdate (copy), isShopQueueCurrent (upval)
				if Tbl1[Key] == p5 and isShopQueueCurrent(p5) then
					SingleEntityResolverModule1.update(Key, ShopDataMustExistBeforeAnOptimisticUpdate)
					
					return PromiseModule.reject(p6)
				else
					return PromiseModule.reject({ kind = "unverified", error = p6 })
				end
			end)
		end
	end
	
	local function refreshGamePassInventory(p5, p6, Promise, p7)
		-- upvalues: Flag (ref), Generation (ref), GetLocalPlayerUserId (copy), p2 (copy), GetGamePassConfigStoreModule (upval), FFlagBuildExperienceMonetizationManageKindsModule (upval)
		if #p6 == 0 then
			return Promise
		else
			return Promise:andThen(function(Result)
				-- upvalues: p7 (copy), Flag (upval), Generation (upval), GetLocalPlayerUserId (upval), p2 (upval), GetGamePassConfigStoreModule (upval), FFlagBuildExperienceMonetizationManageKindsModule (upval), p5 (copy)
				if p7 == nil or (Flag or (p7.generation ~= Generation or p7.userId ~= GetLocalPlayerUserId())) then
					return Result
				end
				local Flag1 = false
				
				for _, Result1 in Result.results do
					if Result1.status ~= "failed" then
						Flag1 = true
						break
					end
				end
				if not Flag1 then
					return Result
				end
				local v1 = (if p2.getGamePassConfigStore == nil then GetGamePassConfigStoreModule else p2.getGamePassConfigStore)()
				
				if FFlagBuildExperienceMonetizationManageKindsModule then
					v1.refetchGamePasses(p5)
					
					return Result
				else
					v1.clear()
					v1.fetchGamePasses(p5)
					
					return Result
				end
			end)
		end
	end
	
	return {
		getManagedPricing = SingleEntityResolverModule.get,
		fetchManagedPricing = SingleEntityResolverModule.fetch,
		getAndFetchManagedPricing = SingleEntityResolverModule.getAndFetch,
		getShops = SingleEntityResolverModule1.get,
		fetchShops = SingleEntityResolverModule1.fetch,
		getAndFetchShops = SingleEntityResolverModule1.getAndFetch,
		getAndFetchPermission = function(UniverseId, CreatorType, CreatorTargetId)
			-- upvalues: DataResolverModule (copy), Tbl (copy), permissionKey (copy)
			local GetAndFetchItemFunction = DataResolverModule.getAndFetchItem
			
			return GetAndFetchItemFunction(permissionKey(UniverseId, CreatorType, CreatorTargetId))
		end,
		fetchPermission = function(UniverseId, CreatorType, CreatorTargetId)
			-- upvalues: DataResolverModule (copy), Tbl (copy), permissionKey (copy)
			local FetchItemFunction = DataResolverModule.fetchItem
			
			return FetchItemFunction(permissionKey(UniverseId, CreatorType, CreatorTargetId))
		end,
		acceptManagedPricing = function(p8)
			-- upvalues: FetchMonetizationOptionsModule (upval), Data (copy), SingleEntityResolverModule (copy)
			return FetchMonetizationOptionsModule.acceptManagedPricing(p8, Data):andThen(function(Result)
				-- upvalues: SingleEntityResolverModule (upval), p8 (copy)
				SingleEntityResolverModule.update(p8, { status = "Accepted" })
				
				return Result
			end)
		end,
		ensureManagedPricingAccepted = function(p8)
			-- upvalues: FetchMonetizationOptionsModule (upval), Data (copy), SingleEntityResolverModule (copy), PromiseModule (upval)
			return FetchMonetizationOptionsModule.getManagedPricing(p8, Data):andThen(function(Result)
				-- upvalues: SingleEntityResolverModule (upval), p8 (copy), PromiseModule (upval), FetchMonetizationOptionsModule (upval), Data (upval)
				SingleEntityResolverModule.update(p8, Result)
				
				if Result.status == "Accepted" then
					return true
				elseif Result.status == "Disabled" then
					return PromiseModule.reject("Managed pricing is not available for this experience.")
				else
					return FetchMonetizationOptionsModule.acceptManagedPricing(p8, Data):andThen(function(Result)
						-- upvalues: SingleEntityResolverModule (upval), p8 (copy)
						SingleEntityResolverModule.update(p8, { status = "Accepted" })
						
						return Result
					end):andThen(function(): boolean
						return true
					end)
				end
			end)
		end,
		updateDeveloperProductsManagedPricing = function(p8, p9, p10)
			-- upvalues: FetchMonetizationOptionsModule (upval), Data (copy)
			return FetchMonetizationOptionsModule.updateDeveloperProductsManagedPricing(p8, p9, p10, Data)
		end,
		updateGamePassesManagedPricing = function(p8, p9, p10)
			-- upvalues: refreshGamePassInventory (copy), runBulkGamePassMutation (copy), FetchMonetizationOptionsModule (upval)
			return refreshGamePassInventory(p8, p9, runBulkGamePassMutation(p9, function(p11)
				-- upvalues: FetchMonetizationOptionsModule (upval), p8 (copy), p9 (copy), p10 (copy)
				return FetchMonetizationOptionsModule.updateGamePassesManagedPricing(p8, p9, p10, p11)
			end))
		end,
		updateGamePassesArchived = function(p8, p9, p10)
			-- upvalues: refreshGamePassInventory (copy), runBulkGamePassMutation (copy), FetchMonetizationOptionsModule (upval)
			return refreshGamePassInventory(p8, p9, runBulkGamePassMutation(p9, function(p11)
				-- upvalues: FetchMonetizationOptionsModule (upval), p8 (copy), p9 (copy), p10 (copy)
				return FetchMonetizationOptionsModule.updateGamePassesArchived(p8, p9, p10, p11)
			end))
		end,
		setShopGlobalIcon = function(Key, IsEnabled)
			-- upvalues: Tbl1 (copy), Flag (ref), Generation (ref), GetLocalPlayerUserId (copy), PromiseModule (upval), performShopGlobalIcon (copy)
			local Entry = Tbl1[Key]
			
			if Entry ~= nil and (Flag or (Entry.generation ~= Generation or Entry.userId ~= GetLocalPlayerUserId())) then
				Tbl1[Key] = nil
			end
			local Entry1 = Tbl1[Key]
			
			if Entry1 == nil then
				Entry1 = {
					pending = 0,
					overlapped = false,
					tail = PromiseModule.resolve(),
					generation = Generation,
					userId = GetLocalPlayerUserId()
				}
				Tbl1[Key] = Entry1
			end
			if Entry1.pending > 0 then
				Entry1.overlapped = true
			end
			Entry1.pending += 1
			local Promise = Entry1.tail:andThen(function()
				-- upvalues: performShopGlobalIcon (upval), Key (copy), IsEnabled (copy), Entry1 (ref)
				return performShopGlobalIcon(Key, IsEnabled, Entry1)
			end)
			Entry1.tail = Promise:andThen(function()
				-- upvalues: Entry1 (ref), Tbl1 (upval), Key (copy)
				local Entry11 = Entry1
				Entry11.pending -= 1
				
				if Entry1.pending == 0 and Tbl1[Key] == Entry1 then
					Tbl1[Key] = nil
				end
			end, function()
				-- upvalues: Entry1 (ref), Tbl1 (upval), Key (copy)
				local Entry11 = Entry1
				Entry11.pending -= 1
				
				if Entry1.pending == 0 and Tbl1[Key] == Entry1 then
					Tbl1[Key] = nil
				end
			end)
			
			return Promise
		end,
		clear = function()
			-- upvalues: SingleEntityResolverModule (copy), SingleEntityResolverModule1 (copy), DataResolverModule (copy), Tbl (copy), Tbl1 (copy)
			SingleEntityResolverModule.clear()
			SingleEntityResolverModule1.clear()
			DataResolverModule.clear()
			table.clear(Tbl)
			table.clear(Tbl1)
		end,
		dispose = function()
			-- upvalues: Flag (ref), Generation (ref), Callback (copy), SingleEntityResolverModule (copy), SingleEntityResolverModule1 (copy), DataResolverModule (copy), Tbl (copy), Tbl1 (copy)
			Flag = true
			Generation += 1
			Callback()
			SingleEntityResolverModule.dispose()
			SingleEntityResolverModule1.dispose()
			DataResolverModule.dispose()
			table.clear(Tbl)
			table.clear(Tbl1)
		end
	}
end