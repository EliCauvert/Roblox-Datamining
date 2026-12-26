-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local _ = require(DataHydration.Parent.HttpClient)
local CreateSingleEntityResolverModule = require(DataHydration.createSingleEntityResolver)
local FFlagExperienceGuidelinesRatingDisplayStoreModule = require(DataHydration.Flags.FFlagExperienceGuidelinesRatingDisplayStore)
local CreateRatingDisplayResolverModule = require(script.Parent.createRatingDisplayResolver)
local FetchExperienceGuidelinesModule = require(script.Parent.fetchExperienceGuidelines)
local SyncGuidelinesAgeToGameStoresFunction = require(script.Parent.syncGuidelinesAgeToGameStores).syncGuidelinesAgeToGameStores
local _ = require(script.Parent.ExperienceGuidelinesStoreTypes)

return function(p1)
	-- upvalues: CreateSingleEntityResolverModule (copy), FetchExperienceGuidelinesModule (copy), SyncGuidelinesAgeToGameStoresFunction (copy), FFlagExperienceGuidelinesRatingDisplayStoreModule (copy), CreateRatingDisplayResolverModule (copy)
	local p2 = p1 or {}
	local Data = { network = p2.network, baseUrl = p2.baseUrl }
	local SingleEntityResolverModule = CreateSingleEntityResolverModule(function(p3)
		-- upvalues: FetchExperienceGuidelinesModule (upval), Data (copy), SyncGuidelinesAgeToGameStoresFunction (upval)
		return FetchExperienceGuidelinesModule.fetchDetailedGuidelines(p3, Data):andThen(function(Result)
			-- upvalues: SyncGuidelinesAgeToGameStoresFunction (upval), p3 (copy)
			SyncGuidelinesAgeToGameStoresFunction(p3, Result)
			
			return Result
		end)
	end)
	
	local function refreshDetailedGuidelines(p3)
		-- upvalues: FetchExperienceGuidelinesModule (upval), Data (copy), SingleEntityResolverModule (copy), SyncGuidelinesAgeToGameStoresFunction (upval)
		return FetchExperienceGuidelinesModule.fetchDetailedGuidelines(p3, Data):andThen(function(Result)
			-- upvalues: SingleEntityResolverModule (upval), p3 (copy), SyncGuidelinesAgeToGameStoresFunction (upval)
			SingleEntityResolverModule.cache.replaceItem(tostring(p3), Result)
			SyncGuidelinesAgeToGameStoresFunction(p3, Result)
			
			return Result
		end)
	end
	
	local RatingDisplayResolverModule = if FFlagExperienceGuidelinesRatingDisplayStoreModule then CreateRatingDisplayResolverModule(Data) else nil
	
	return {
		getDetailedGuidelines = SingleEntityResolverModule.get,
		fetchDetailedGuidelines = SingleEntityResolverModule.fetch,
		refreshDetailedGuidelines = refreshDetailedGuidelines,
		getAndFetchDetailedGuidelines = SingleEntityResolverModule.getAndFetch,
		updateDetailedGuidelines = function(p3, p4)
			-- upvalues: SingleEntityResolverModule (copy), SyncGuidelinesAgeToGameStoresFunction (upval)
			SingleEntityResolverModule.update(p3, p4)
			SyncGuidelinesAgeToGameStoresFunction(p3, p4)
		end,
		getRatingDisplay = if FFlagExperienceGuidelinesRatingDisplayStoreModule then RatingDisplayResolverModule.getRatingDisplay else nil,
		getAndFetchRatingDisplay = if FFlagExperienceGuidelinesRatingDisplayStoreModule then RatingDisplayResolverModule.getAndFetchRatingDisplay else nil,
		getAndFetchRatingDisplays = if FFlagExperienceGuidelinesRatingDisplayStoreModule then RatingDisplayResolverModule.getAndFetchRatingDisplays else nil,
		fetchRatingDisplay = if FFlagExperienceGuidelinesRatingDisplayStoreModule then RatingDisplayResolverModule.fetchRatingDisplay else nil,
		getRatingDisplayAccountResetGeneration = if FFlagExperienceGuidelinesRatingDisplayStoreModule then RatingDisplayResolverModule.getAccountResetGeneration else nil,
		clear = if FFlagExperienceGuidelinesRatingDisplayStoreModule then function()
			-- upvalues: SingleEntityResolverModule (copy), RatingDisplayResolverModule (copy)
			SingleEntityResolverModule.clear()
			RatingDisplayResolverModule.clear()
		end else SingleEntityResolverModule.clear,
		dispose = if FFlagExperienceGuidelinesRatingDisplayStoreModule then function()
			-- upvalues: SingleEntityResolverModule (copy), RatingDisplayResolverModule (copy)
			SingleEntityResolverModule.dispose()
			RatingDisplayResolverModule.dispose()
		end else SingleEntityResolverModule.dispose
	}
end