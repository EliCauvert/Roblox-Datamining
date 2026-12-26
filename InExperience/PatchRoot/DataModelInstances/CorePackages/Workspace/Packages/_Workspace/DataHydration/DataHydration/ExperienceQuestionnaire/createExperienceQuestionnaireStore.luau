-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local _ = require(DataHydration.Parent.HttpClient)
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local _ = require(DataHydration.DataHydrationTypes)
local CreateSingleEntityResolverModule = require(DataHydration.createSingleEntityResolver)
local FetchExperienceQuestionnaireModule = require(script.Parent.fetchExperienceQuestionnaire)
local _ = require(script.Parent.ExperienceQuestionnaireStoreTypes)

return function(p1)
	-- upvalues: CreateSingleEntityResolverModule (copy), FetchExperienceQuestionnaireModule (copy), CreateDataCacheModule (copy), CreateDataResolverModule (copy)
	local p2 = p1 or {}
	local Data = { network = p2.network, baseUrl = p2.baseUrl }
	local SingleEntityResolverModule = CreateSingleEntityResolverModule(function(p3)
		-- upvalues: FetchExperienceQuestionnaireModule (upval), Data (copy)
		return FetchExperienceQuestionnaireModule.fetchEligibility(p3, Data)
	end)
	local SingleEntityResolverModule1 = CreateSingleEntityResolverModule(function(p3)
		-- upvalues: FetchExperienceQuestionnaireModule (upval), Data (copy)
		return FetchExperienceQuestionnaireModule.fetchMetadataStatus(p3, Data)
	end)
	local SingleEntityResolverModule2 = CreateSingleEntityResolverModule(function(p3)
		-- upvalues: FetchExperienceQuestionnaireModule (upval), Data (copy)
		return FetchExperienceQuestionnaireModule.fetchActiveResponse(p3, Data)
	end)
	local SingleEntityResolverModule3 = CreateSingleEntityResolverModule(function(p3)
		-- upvalues: FetchExperienceQuestionnaireModule (upval), Data (copy)
		return FetchExperienceQuestionnaireModule.fetchLatestQuestionnaire(p3, Data)
	end)
	local SingleEntityResolverModule4 = CreateSingleEntityResolverModule(function(p3)
		-- upvalues: FetchExperienceQuestionnaireModule (upval), Data (copy)
		return FetchExperienceQuestionnaireModule.fetchLatestSubmission(p3, Data)
	end)
	local DataResolverModule = CreateDataResolverModule({
		supportsMultiGet = false,
		cache = CreateDataCacheModule(),
		fetchFn = function(p3, _)
			-- upvalues: FetchExperienceQuestionnaireModule (upval), Data (copy)
			return FetchExperienceQuestionnaireModule.fetchQuestionnaireById(p3, Data)
		end
	})
	
	return {
		getEligibility = SingleEntityResolverModule.get,
		fetchEligibility = SingleEntityResolverModule.fetch,
		getAndFetchEligibility = SingleEntityResolverModule.getAndFetch,
		getMetadataStatus = SingleEntityResolverModule1.get,
		fetchMetadataStatus = SingleEntityResolverModule1.fetch,
		getAndFetchMetadataStatus = SingleEntityResolverModule1.getAndFetch,
		getActiveResponse = SingleEntityResolverModule2.get,
		fetchActiveResponse = SingleEntityResolverModule2.fetch,
		getAndFetchActiveResponse = SingleEntityResolverModule2.getAndFetch,
		getLatestQuestionnaire = SingleEntityResolverModule3.get,
		fetchLatestQuestionnaire = SingleEntityResolverModule3.fetch,
		getAndFetchLatestQuestionnaire = SingleEntityResolverModule3.getAndFetch,
		getQuestionnaireById = function(p3)
			-- upvalues: DataResolverModule (copy)
			return DataResolverModule.getCachedItem(p3)
		end,
		fetchQuestionnaireById = function(p3)
			-- upvalues: DataResolverModule (copy)
			return DataResolverModule.fetchItem(p3)
		end,
		getAndFetchQuestionnaireById = function(p3)
			-- upvalues: DataResolverModule (copy)
			return DataResolverModule.getAndFetchItem(p3)
		end,
		getLatestSubmission = SingleEntityResolverModule4.get,
		fetchLatestSubmission = SingleEntityResolverModule4.fetch,
		getAndFetchLatestSubmission = SingleEntityResolverModule4.getAndFetch,
		saveSubmission = function(p3, p4)
			-- upvalues: FetchExperienceQuestionnaireModule (upval), Data (copy), SingleEntityResolverModule2 (copy), SingleEntityResolverModule4 (copy)
			return FetchExperienceQuestionnaireModule.saveSubmission(p3, p4, Data):andThen(function(Result)
				-- upvalues: SingleEntityResolverModule2 (upval), p3 (copy), SingleEntityResolverModule4 (upval)
				SingleEntityResolverModule2.fetch(p3)
				SingleEntityResolverModule4.fetch(p3)
				
				return Result
			end)
		end,
		validateResponses = function(p3)
			-- upvalues: FetchExperienceQuestionnaireModule (upval), Data (copy)
			return FetchExperienceQuestionnaireModule.validateResponses(p3, Data)
		end,
		previewSubmission = function(p3)
			-- upvalues: FetchExperienceQuestionnaireModule (upval), Data (copy)
			return FetchExperienceQuestionnaireModule.previewSubmission(p3, Data)
		end,
		clear = function()
			-- upvalues: SingleEntityResolverModule (copy), SingleEntityResolverModule1 (copy), SingleEntityResolverModule2 (copy), SingleEntityResolverModule3 (copy), DataResolverModule (copy), SingleEntityResolverModule4 (copy)
			SingleEntityResolverModule.clear()
			SingleEntityResolverModule1.clear()
			SingleEntityResolverModule2.clear()
			SingleEntityResolverModule3.clear()
			DataResolverModule.clear()
			SingleEntityResolverModule4.clear()
		end,
		dispose = function()
			-- upvalues: SingleEntityResolverModule (copy), SingleEntityResolverModule1 (copy), SingleEntityResolverModule2 (copy), SingleEntityResolverModule3 (copy), DataResolverModule (copy), SingleEntityResolverModule4 (copy)
			SingleEntityResolverModule.dispose()
			SingleEntityResolverModule1.dispose()
			SingleEntityResolverModule2.dispose()
			SingleEntityResolverModule3.dispose()
			DataResolverModule.dispose()
			SingleEntityResolverModule4.dispose()
		end
	}
end