-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local CryoModule = require(Parent.Cryo)
local _ = require(Parent.HttpClient)
local CreateSingleEntityResolverModule = require(DataHydration.createSingleEntityResolver)
local FetchUniverseConfigurationModule = require(script.Parent.fetchUniverseConfiguration)
local GetPrivacyTypeForAudiencesModule = require(script.Parent.getPrivacyTypeForAudiences)
local _ = require(script.Parent.UniverseConfigurationStoreTypes)

return function(p1)
	-- upvalues: CreateSingleEntityResolverModule (copy), FetchUniverseConfigurationModule (copy), CryoModule (copy), GetPrivacyTypeForAudiencesModule (copy)
	local p2 = p1 or {}
	local Data = { network = p2.network, baseUrl = p2.baseUrl }
	local Generation = 0
	local T = {}
	local SingleEntityResolverModule = CreateSingleEntityResolverModule(function(p3)
		-- upvalues: Generation (ref), FetchUniverseConfigurationModule (upval), Data (copy), T (ref), CryoModule (upval)
		Generation += 1
		local Generation1: number = Generation
		
		return FetchUniverseConfigurationModule.fetchSummary(p3, Data):andThen(function(Result)
			-- upvalues: T (upval), p3 (copy), Generation1 (copy), CryoModule (upval)
			local Entry = T[p3]
			
			if Entry == nil then
				return Result
			elseif Generation1 <= Entry.generation then
				return CryoModule.Dictionary.join(Result, Entry.patch)
			else
				T[p3] = nil
				
				return Result
			end
		end)
	end)
	local SingleEntityResolverModule1 = CreateSingleEntityResolverModule(function(p3)
		-- upvalues: FetchUniverseConfigurationModule (upval), Data (copy)
		return FetchUniverseConfigurationModule.fetchConfiguration(p3, Data)
	end)
	local SingleEntityResolverModule2 = CreateSingleEntityResolverModule(function(p3)
		-- upvalues: FetchUniverseConfigurationModule (upval), Data (copy)
		return FetchUniverseConfigurationModule.fetchTeamCreate(p3, Data)
	end)
	
	local function getSummaryPatch(p3)
		-- upvalues: GetPrivacyTypeForAudiencesModule (upval)
		local T = {}
		
		if p3.name ~= nil then
			T.name = p3.name
		end
		if p3.description ~= nil then
			T.description = p3.description
		end
		if p3.isArchived ~= nil then
			T.isArchived = p3.isArchived
		end
		if p3.audiences ~= nil then
			T.audiences = p3.audiences
			T.privacyType = GetPrivacyTypeForAudiencesModule(p3.audiences)
		end
		return if next(T) == nil then nil else T
	end
	
	return {
		getSummary = SingleEntityResolverModule.get,
		fetchSummary = SingleEntityResolverModule.fetch,
		refreshSummary = function(p3)
			-- upvalues: FetchUniverseConfigurationModule (upval), Data (copy), SingleEntityResolverModule (copy)
			return FetchUniverseConfigurationModule.fetchSummary(p3, Data):andThen(function(Result)
				-- upvalues: SingleEntityResolverModule (upval), p3 (copy)
				SingleEntityResolverModule.cache.replaceItem(tostring(p3), Result)
				
				return Result
			end)
		end,
		getAndFetchSummary = SingleEntityResolverModule.getAndFetch,
		updateSummary = function(p3, p4)
			-- upvalues: SingleEntityResolverModule (copy), CryoModule (upval)
			local DataResult = SingleEntityResolverModule.get(p3).data(false)
			
			if DataResult ~= nil then
				SingleEntityResolverModule.update(p3, (CryoModule.Dictionary.join(DataResult, p4)))
			end
		end,
		getConfiguration = SingleEntityResolverModule1.get,
		fetchConfiguration = SingleEntityResolverModule1.fetch,
		refreshConfiguration = function(p3)
			-- upvalues: FetchUniverseConfigurationModule (upval), Data (copy), SingleEntityResolverModule1 (copy)
			return FetchUniverseConfigurationModule.fetchConfiguration(p3, Data):andThen(function(Result)
				-- upvalues: SingleEntityResolverModule1 (upval), p3 (copy)
				SingleEntityResolverModule1.cache.replaceItem(tostring(p3), Result)
				
				return Result
			end)
		end,
		getAndFetchConfiguration = SingleEntityResolverModule1.getAndFetch,
		updateConfiguration = function(p3, p4)
			-- upvalues: SingleEntityResolverModule1 (copy), CryoModule (upval)
			local DataResult = SingleEntityResolverModule1.get(p3).data(false)
			
			if DataResult ~= nil then
				SingleEntityResolverModule1.update(p3, (CryoModule.Dictionary.join(DataResult, p4)))
			end
		end,
		patchConfiguration = function(p3, p4)
			-- upvalues: FetchUniverseConfigurationModule (upval), Data (copy), SingleEntityResolverModule1 (copy), getSummaryPatch (copy), SingleEntityResolverModule (copy), T (ref), Generation (ref), CryoModule (upval)
			return FetchUniverseConfigurationModule.patchConfiguration(p3, p4, Data):andThen(function(Result)
				-- upvalues: SingleEntityResolverModule1 (upval), p3 (copy), p4 (copy), getSummaryPatch (upval), SingleEntityResolverModule (upval), T (upval), Generation (upval), CryoModule (upval)
				SingleEntityResolverModule1.update(p3, Result)
				SingleEntityResolverModule1.update(p3, p4)
				local SummaryPatch = getSummaryPatch(p4)
				
				if SummaryPatch ~= nil and SingleEntityResolverModule.get(p3).data(false) ~= nil then
					T[p3] = { generation = Generation, patch = SummaryPatch }
					local DataResult = SingleEntityResolverModule.get(p3).data(false)
					
					if DataResult ~= nil then
						SingleEntityResolverModule.update(p3, (CryoModule.Dictionary.join(DataResult, SummaryPatch)))
					end
				end
				return (SingleEntityResolverModule1.get(p3).data(false))
			end)
		end,
		getTeamCreate = SingleEntityResolverModule2.get,
		fetchTeamCreate = SingleEntityResolverModule2.fetch,
		getAndFetchTeamCreate = SingleEntityResolverModule2.getAndFetch,
		setTeamCreate = function(p3, p4)
			-- upvalues: FetchUniverseConfigurationModule (upval), Data (copy), SingleEntityResolverModule2 (copy)
			return FetchUniverseConfigurationModule.setTeamCreate(p3, p4, Data):andThen(function(Result)
				-- upvalues: SingleEntityResolverModule2 (upval), p3 (copy)
				SingleEntityResolverModule2.update(p3, Result)
				
				return Result
			end)
		end,
		clear = function()
			-- upvalues: Generation (ref), T (ref), SingleEntityResolverModule (copy), SingleEntityResolverModule1 (copy), SingleEntityResolverModule2 (copy)
			Generation = 0
			T = {}
			SingleEntityResolverModule.clear()
			SingleEntityResolverModule1.clear()
			SingleEntityResolverModule2.clear()
		end,
		dispose = function()
			-- upvalues: SingleEntityResolverModule (copy), SingleEntityResolverModule1 (copy), SingleEntityResolverModule2 (copy)
			SingleEntityResolverModule.dispose()
			SingleEntityResolverModule1.dispose()
			SingleEntityResolverModule2.dispose()
		end
	}
end