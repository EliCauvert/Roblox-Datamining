-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.2ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local PromiseModule = require(Parent.Promise)
local _ = require(Parent.MomentsTypes)
local SignalsModule = require(Parent.Signals)
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local DataHydrationTypesModule = require(DataHydration.DataHydrationTypes)
local DataHydrationUtilsModule = require(DataHydration.DataHydrationUtils)
local _ = require(script.Parent.MomentsStoreTypes)

return function(p1)
	-- upvalues: CreateDataCacheModule (copy), CreateDataResolverModule (copy), PromiseModule (copy), SignalsModule (copy), DataHydrationTypesModule (copy), LocalUserIdStore (copy), DataHydrationUtilsModule (copy)
	local DataCacheModule = CreateDataCacheModule()
	local DataResolverModule = CreateDataResolverModule({
		supportsMultiGet = false,
		replaceItems = true,
		cache = DataCacheModule,
		fetchFn = function(_, _)
			-- upvalues: PromiseModule (upval)
			return PromiseModule.reject("Moments comments V1 has no get-comment-by-id API")
		end
	})
	local DataCacheModule1 = CreateDataCacheModule()
	local Signal, Signal2 = SignalsModule.createSignal(0)
	
	local function normalizeOwnerId(CurrentUserId): string --[[ Line: 37 | Recovered 5 calls inlined by the compiler ]]
		if CurrentUserId == nil or CurrentUserId == "" then
			return ""
		else
			local Text = tostring(CurrentUserId)
			local Number: number? = tonumber(Text)
			
			return if Number == nil or not (Number <= 0) then Text else ""
		end
	end
	
	local function getGenerationAwareResult(CachedItem, p2)
		-- upvalues: Signal (copy), DataHydrationTypesModule (upval)
		return {
			data = function(p3)
				-- upvalues: Signal (upval), p2 (copy), CachedItem (copy)
				if Signal(p3) == p2 then
					return CachedItem.data(p3)
				else
					return nil
				end
			end,
			status = function(p3)
				-- upvalues: Signal (upval), p2 (copy), DataHydrationTypesModule (upval), CachedItem (copy)
				if Signal(p3) == p2 then
					return CachedItem.status(p3)
				else
					return DataHydrationTypesModule.DataStatus.NotReady
				end
			end
		}
	end
	
	local function clearCaches() --[[ Line: 63 | Recovered 4 calls inlined by the compiler ]]
		-- upvalues: DataResolverModule (copy), DataCacheModule1 (copy)
		DataResolverModule.clear()
		DataCacheModule1.clear()
	end
	
	local function invalidate()
		-- upvalues: DataResolverModule (copy), DataCacheModule1 (copy), Signal2 (copy), Signal (copy), clearCaches (copy)
		clearCaches()
		Signal2(Signal(false) + 1)
	end
	
	local CurrentUserId = LocalUserIdStore.getCurrentUserId(false)
	local NormalizeOwnerIdResult: string = normalizeOwnerId(CurrentUserId)
	local LocalPlayerUserId = DataHydrationUtilsModule.getLocalPlayerUserId()
	local NormalizeOwnerIdResult1: string = normalizeOwnerId(LocalPlayerUserId)
	local NormalizeOwnerIdResult2: string = if NormalizeOwnerIdResult == "" then NormalizeOwnerIdResult1 else NormalizeOwnerIdResult
	local ObserveLocalPlayerUserIdResult = DataHydrationUtilsModule.observeLocalPlayerUserId(function(p2)
		-- upvalues: NormalizeOwnerIdResult2 (ref), DataResolverModule (copy), DataCacheModule1 (copy), Signal2 (copy), Signal (copy), normalizeOwnerId (copy), clearCaches (copy)
		local NormalizeOwnerIdResult: string = normalizeOwnerId(p2)
		if NormalizeOwnerIdResult ~= NormalizeOwnerIdResult2 then
			NormalizeOwnerIdResult2 = NormalizeOwnerIdResult
			clearCaches()
			Signal2(Signal(false) + 1)
		end
	end)
	local NormalizeOwnerIdResult3: string = NormalizeOwnerIdResult
	local Effect = SignalsModule.createEffect(function(p2)
		-- upvalues: LocalUserIdStore (upval), NormalizeOwnerIdResult3 (ref), NormalizeOwnerIdResult2 (ref), DataResolverModule (copy), DataCacheModule1 (copy), Signal2 (copy), Signal (copy), normalizeOwnerId (copy), clearCaches (copy)
		local CurrentUserId = LocalUserIdStore.getCurrentUserId(p2)
		local NormalizeOwnerIdResult: string = normalizeOwnerId(CurrentUserId)
		if NormalizeOwnerIdResult == NormalizeOwnerIdResult3 then return end
		NormalizeOwnerIdResult3 = NormalizeOwnerIdResult
		local NormalizeOwnerIdResult1: string = normalizeOwnerId(NormalizeOwnerIdResult)
		if NormalizeOwnerIdResult1 ~= NormalizeOwnerIdResult2 then
			NormalizeOwnerIdResult2 = NormalizeOwnerIdResult1
			clearCaches()
			Signal2(Signal(false) + 1)
		end
	end)
	local Flag = false
	
	return {
		getCachedComment = function(p2)
			-- upvalues: Signal (copy), DataResolverModule (copy), getGenerationAwareResult (copy)
			local SignalResult = Signal(false)
			
			return (getGenerationAwareResult(DataResolverModule.getCachedItem(p2), SignalResult))
		end,
		getCachedMomentComments = function(p2)
			-- upvalues: Signal (copy), DataCacheModule1 (copy), getGenerationAwareResult (copy)
			local SignalResult = Signal(false)
			
			return (getGenerationAwareResult(DataCacheModule1.getItem(p2), SignalResult))
		end,
		upsertComments = function(List, p2)
			-- upvalues: Signal (copy), DataCacheModule (copy)
			if p2 ~= nil and p2 ~= Signal(false) then return end
			local T = {}
			
			for _, Value in List do
				T[Value.commentId] = Value
			end
			DataCacheModule.replaceItems(T)
		end,
		upsertMomentComments = function(p3, p4)
			-- upvalues: Signal (copy), DataCacheModule1 (copy)
			if p4 == nil or p4 == Signal(false) then
				DataCacheModule1.replaceItems(p3)
			end
		end,
		getOwnerGeneration = Signal,
		clear = function()
			-- upvalues: DataResolverModule (copy), DataCacheModule1 (copy), Signal2 (copy), Signal (copy), clearCaches (copy)
			clearCaches()
			Signal2(Signal(false) + 1)
		end,
		dispose = function()
			-- upvalues: Flag (ref), ObserveLocalPlayerUserIdResult (copy), Effect (copy), Signal2 (copy), Signal (copy), DataResolverModule (copy), DataCacheModule1 (copy)
			if not Flag then
				Flag = true
				ObserveLocalPlayerUserIdResult()
				Effect()
				Signal2(Signal(false) + 1)
				DataResolverModule.dispose()
				DataCacheModule1.dispose()
			end
		end
	}
end