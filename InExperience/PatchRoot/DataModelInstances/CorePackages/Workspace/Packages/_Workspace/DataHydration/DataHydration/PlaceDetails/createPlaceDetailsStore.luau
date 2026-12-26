-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local DashModule = require(Parent.Dash)
local _ = require(Parent.HttpClient)
local FFlagLoadingScreenSharedUniverseId = require(Parent.SharedFlags).FFlagLoadingScreenSharedUniverseId
local FFlagBuildExperienceMonetizationMultiKindModule = require(DataHydration.Flags.FFlagBuildExperienceMonetizationMultiKind)
local FFlagDataHydrationAccountResetGenerationModule = require(DataHydration.Flags.FFlagDataHydrationAccountResetGeneration)
local FFlagBuildExperienceMonetizationMultiKindModule1 = FFlagBuildExperienceMonetizationMultiKindModule or FFlagDataHydrationAccountResetGenerationModule
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local _ = require(DataHydration.DataHydrationTypes)
local FetchPlaceDetailsModule = require(script.Parent.fetchPlaceDetails)
local _ = require(script.Parent.PlaceDetailsStoreTypes)

return function(p1)
	-- upvalues: CreateDataCacheModule (copy), CreateDataResolverModule (copy), FetchPlaceDetailsModule (copy), DashModule (copy), FFlagLoadingScreenSharedUniverseId (copy), FFlagBuildExperienceMonetizationMultiKindModule1 (copy)
	local p2 = p1 or {}
	local Data = { network = p2.network, baseUrl = p2.baseUrl }
	local DataCacheModule = CreateDataCacheModule()
	local DataResolverModule = CreateDataResolverModule({
		replaceItems = true,
		requestBatchSize = 50,
		cache = DataCacheModule,
		queueProcessDelaySec = p2.queueProcessDelaySec or 0.05,
		fetchFn = function(p3)
			-- upvalues: FetchPlaceDetailsModule (upval), DashModule (upval), Data (copy)
			return FetchPlaceDetailsModule(DashModule.keys(p3), Data):andThen(function(Result)
				local T = {}
				
				for _, Value in Result or {} do
					if Value and Value.placeId then
						T[tostring(Value.placeId)] = {
							universeId = if Value.universeId then tostring(Value.universeId) else nil,
							name = Value.name
						}
					end
				end
				return T
			end)
		end
	})
	
	return {
		getPlaceDetails = DataResolverModule.getCachedItem,
		getAndFetchPlaceDetails = function(p4)
			-- upvalues: DataResolverModule (copy)
			return (DataResolverModule.getAndFetchItem(p4))
		end,
		updatePlaceDetails = function(p4, p5)
			-- upvalues: DataCacheModule (copy)
			DataCacheModule.replaceItems({ [p4] = p5 })
		end,
		clear = DataResolverModule.clear,
		dispose = DataResolverModule.dispose,
		getAccountResetGeneration = if FFlagLoadingScreenSharedUniverseId and FFlagBuildExperienceMonetizationMultiKindModule1 then DataResolverModule.getAccountResetGeneration else nil
	}
end