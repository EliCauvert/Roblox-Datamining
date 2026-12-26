-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.2ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local DataStatus = require(DataHydration.DataHydrationTypes).DataStatus
local CryoModule = require(Parent.Cryo)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local RequestsModule = require(DataHydration.Presence.Requests)
local _ = require(script.Parent.Requests.MultiGetPresenceByUserIds)
local NormalizePresenceRawDataModule = require(script.Parent.normalizePresenceRawData)
local FFlagProfileCTAHydratePresenceFromMetadataModule = require(DataHydration.Flags.FFlagProfileCTAHydratePresenceFromMetadata)
local FFlagPresenceStoreRefetchOnClearModule = require(DataHydration.Flags.FFlagPresenceStoreRefetchOnClear)
local FFlagPresenceStoreKeepLastKnownPresenceModule = require(DataHydration.Flags.FFlagPresenceStoreKeepLastKnownPresence)
local PresenceStorePollingTtlSec = game:DefineFastInt("PresenceStorePollingTtlSec", 60)
local RTEPresenceStorePollingTtlSec = game:DefineFastInt("RTEPresenceStorePollingTtlSec", 0)
game:DefineFastInt("PresenceStoreProcessDelaySec", 1)

local function getFIntPresenceStoreProcessDelaySec()
	return game:GetFastInt("PresenceStoreProcessDelaySec")
end

return function()
	-- upvalues: CreateDataCacheModule (copy), PresenceStorePollingTtlSec (copy), RTEPresenceStorePollingTtlSec (copy), CreateDataResolverModule (copy), FFlagPresenceStoreKeepLastKnownPresenceModule (copy), CryoModule (copy), RequestsModule (copy), NormalizePresenceRawDataModule (copy), SignalsModule (copy), FFlagPresenceStoreRefetchOnClearModule (copy), DataStatus (copy), FFlagProfileCTAHydratePresenceFromMetadataModule (copy), SignalsExperimentalModule (copy)
	local DataCacheModule = CreateDataCacheModule(PresenceStorePollingTtlSec)
	local DataCacheModule1 = CreateDataCacheModule(if RTEPresenceStorePollingTtlSec > 0 then RTEPresenceStorePollingTtlSec else math.huge)
	local T = {}
	local Effects = {}
	local DataResolverModule = CreateDataResolverModule({
		cache = DataCacheModule,
		supportsMutations = FFlagPresenceStoreKeepLastKnownPresenceModule,
		queueProcessDelaySec = game:GetFastInt("PresenceStoreProcessDelaySec"),
		fetchFn = function(p1)
			-- upvalues: CryoModule (upval), RequestsModule (upval), NormalizePresenceRawDataModule (upval)
			return RequestsModule.MultiGetPresenceByUserIds((CryoModule.Dictionary.keys(p1))):andThen(function(Result)
				-- upvalues: NormalizePresenceRawDataModule (upval)
				local T = {}
				
				for _, Value in Result and Result.responseBody and Result.responseBody.userPresences or {} do
					local NormalizePresenceRawDataModuleResult = NormalizePresenceRawDataModule(Value)
					
					if NormalizePresenceRawDataModuleResult then
						T[NormalizePresenceRawDataModuleResult.id] = NormalizePresenceRawDataModuleResult
					end
				end
				return T
			end)
		end
	})
	
	local function updatePresenceCaches(Key, p2, p3)
		-- upvalues: FFlagProfileCTAHydratePresenceFromMetadataModule (upval), DataCacheModule (copy), DataCacheModule1 (copy), T (copy)
		if FFlagProfileCTAHydratePresenceFromMetadataModule and p3 and p3.isRealtimeUnknown then
			DataCacheModule.replaceItem(Key, p2)
		else
			DataCacheModule.replaceItem(Key, p2)
			local IsIsUpdatedRealtime: boolean = if p3 then p3.isUpdatedRealtime == true else false
			DataCacheModule1.replaceItem(Key, IsIsUpdatedRealtime)
			T[Key] = IsIsUpdatedRealtime
		end
	end
	
	local function disposeLockAwarePresenceEffects()
		-- upvalues: Effects (copy), FFlagPresenceStoreKeepLastKnownPresenceModule (upval), DataResolverModule (copy)
		for i, Effect in Effects do
			Effect()
			
			if FFlagPresenceStoreKeepLastKnownPresenceModule then
				DataResolverModule.clearMutation(i)
			end
		end
		table.clear(Effects)
	end
	
	return {
		GetPresenceByUserId = function(Key, p2)
			-- upvalues: DataResolverModule (copy), Effects (copy), SignalsModule (upval), DataCacheModule1 (copy), FFlagPresenceStoreRefetchOnClearModule (upval), FFlagPresenceStoreKeepLastKnownPresenceModule (upval), DataStatus (upval)
			if p2 and p2.skipFetch == true then
				return DataResolverModule.getCachedItem(Key)
			end
			if Effects[Key] == nil then
				Effects[Key] = SignalsModule.createEffect(function(p3)
					-- upvalues: DataCacheModule1 (upval), Key (copy), DataResolverModule (upval), FFlagPresenceStoreRefetchOnClearModule (upval), FFlagPresenceStoreKeepLastKnownPresenceModule (upval), DataStatus (upval)
					local Item, _ = DataCacheModule1.getItem(Key)
					local CachedItem = DataResolverModule.getCachedItem(Key)
					
					if FFlagPresenceStoreRefetchOnClearModule then
						local DataResult = CachedItem.data(p3)
						
						if FFlagPresenceStoreKeepLastKnownPresenceModule and (DataResult ~= nil or CachedItem.status(p3) == DataStatus.Failed) then
							DataResolverModule.clearMutation(Key)
						end
						if Item.data(p3) == true and DataResult ~= nil then return end
					elseif Item.data(p3) == true and CachedItem ~= nil then
						return
					end
					DataResolverModule.getAndFetchItem(Key)
				end)
			end
			if FFlagPresenceStoreKeepLastKnownPresenceModule then
				return DataResolverModule.getOptimisticCachedItem(Key)
			else
				return DataResolverModule.getCachedItem(Key)
			end
		end,
		UpdateUserPresence = function(Key, p2, p3)
			-- upvalues: FFlagPresenceStoreRefetchOnClearModule (upval), SignalsExperimentalModule (upval), FFlagPresenceStoreKeepLastKnownPresenceModule (upval), Effects (copy), DataResolverModule (copy), FFlagProfileCTAHydratePresenceFromMetadataModule (upval), DataCacheModule (copy), DataCacheModule1 (copy), T (copy)
			if FFlagPresenceStoreRefetchOnClearModule then
				SignalsExperimentalModule.batch(function()
					-- upvalues: FFlagPresenceStoreKeepLastKnownPresenceModule (upval), p2 (copy), Effects (upval), Key (copy), DataResolverModule (upval), p3 (copy), FFlagProfileCTAHydratePresenceFromMetadataModule (upval), DataCacheModule (upval), DataCacheModule1 (upval), T (upval)
					if FFlagPresenceStoreKeepLastKnownPresenceModule then
						if p2 == nil and Effects[Key] then
							local DataResult = DataResolverModule.getOptimisticCachedItem(Key).data(false)
							
							if DataResult ~= nil then
								DataResolverModule.clearMutation(Key)
								DataResolverModule.setMutation(Key, DataResult)
							end
						elseif p2 ~= nil then
							DataResolverModule.clearMutation(Key)
						end
					end
					if FFlagProfileCTAHydratePresenceFromMetadataModule and p3 and p3.isRealtimeUnknown then
						DataCacheModule.replaceItem(Key, p2)
					else
						DataCacheModule.replaceItem(Key, p2)
						local IsIsUpdatedRealtime: boolean = if p3 then p3.isUpdatedRealtime == true else false
						DataCacheModule1.replaceItem(Key, IsIsUpdatedRealtime)
						T[Key] = IsIsUpdatedRealtime
					end
				end)
				
				return
			end
			if FFlagProfileCTAHydratePresenceFromMetadataModule and p3 and p3.isRealtimeUnknown then
				DataCacheModule.replaceItem(Key, p2)
			else
				DataCacheModule.replaceItem(Key, p2)
				local IsIsUpdatedRealtime: boolean = if p3 then p3.isUpdatedRealtime == true else false
				DataCacheModule1.replaceItem(Key, IsIsUpdatedRealtime)
				T[Key] = IsIsUpdatedRealtime
			end
		end,
		RefreshPresenceByUserId = function(p2)
			-- upvalues: DataResolverModule (copy)
			DataResolverModule.fetchItem(p2)
		end,
		clear = function()
			-- upvalues: disposeLockAwarePresenceEffects (copy), DataCacheModule1 (copy), DataResolverModule (copy)
			disposeLockAwarePresenceEffects()
			DataCacheModule1.clear()
			DataResolverModule.clear()
		end,
		dispose = function()
			-- upvalues: disposeLockAwarePresenceEffects (copy), DataCacheModule1 (copy), DataResolverModule (copy)
			disposeLockAwarePresenceEffects()
			DataCacheModule1.dispose()
			DataResolverModule.dispose()
		end
	}
end