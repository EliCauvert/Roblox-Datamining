-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local _ = require(DataHydration.Parent.HttpClient)
local CreateSingleEntityResolverModule = require(DataHydration.createSingleEntityResolver)
local FetchUniverseActivationModule = require(script.Parent.fetchUniverseActivation)
local _ = require(script.Parent.UniverseActivationStoreTypes)

return function(p1)
	-- upvalues: CreateSingleEntityResolverModule (copy), FetchUniverseActivationModule (copy)
	local p2 = p1 or {}
	local Data = { network = p2.network, baseUrl = p2.baseUrl }
	local SingleEntityResolverModule = CreateSingleEntityResolverModule(function(p3)
		-- upvalues: FetchUniverseActivationModule (upval), Data (copy)
		return FetchUniverseActivationModule.fetchEligibility(p3, Data)
	end)
	local SingleEntityResolverModule1 = CreateSingleEntityResolverModule(function(p3)
		-- upvalues: FetchUniverseActivationModule (upval), Data (copy)
		return FetchUniverseActivationModule.fetchAudiences(p3, Data)
	end)
	
	return {
		getEligibility = SingleEntityResolverModule.get,
		fetchEligibility = SingleEntityResolverModule.fetch,
		getAndFetchEligibility = SingleEntityResolverModule.getAndFetch,
		refreshEligibility = function(p3)
			-- upvalues: FetchUniverseActivationModule (upval), Data (copy), SingleEntityResolverModule (copy)
			return FetchUniverseActivationModule.fetchEligibility(p3, Data):andThen(function(Result)
				-- upvalues: SingleEntityResolverModule (upval), p3 (copy)
				SingleEntityResolverModule.cache.replaceItem(tostring(p3), Result)
				
				return Result
			end)
		end,
		updateEligibility = SingleEntityResolverModule.update,
		activate = function(p3, p4)
			-- upvalues: FetchUniverseActivationModule (upval), Data (copy), SingleEntityResolverModule (copy)
			return FetchUniverseActivationModule.activate(p3, p4, Data):andThen(function(Result)
				-- upvalues: SingleEntityResolverModule (upval), p3 (copy)
				SingleEntityResolverModule.fetch(p3)
				
				return Result
			end)
		end,
		deactivate = function(p3)
			-- upvalues: FetchUniverseActivationModule (upval), Data (copy), SingleEntityResolverModule (copy)
			return FetchUniverseActivationModule.deactivate(p3, Data):andThen(function(Result)
				-- upvalues: SingleEntityResolverModule (upval), p3 (copy)
				SingleEntityResolverModule.fetch(p3)
				
				return Result
			end)
		end,
		setAudiences = function(p3, p4)
			-- upvalues: FetchUniverseActivationModule (upval), Data (copy), SingleEntityResolverModule1 (copy)
			return FetchUniverseActivationModule.setAudiences(p3, p4, Data):andThen(function(Result)
				-- upvalues: SingleEntityResolverModule1 (upval), p3 (copy)
				SingleEntityResolverModule1.update(p3, Result)
				
				return Result
			end)
		end,
		getAudiences = SingleEntityResolverModule1.get,
		fetchAudiences = SingleEntityResolverModule1.fetch,
		getAndFetchAudiences = SingleEntityResolverModule1.getAndFetch,
		clear = function()
			-- upvalues: SingleEntityResolverModule (copy), SingleEntityResolverModule1 (copy)
			SingleEntityResolverModule.clear()
			SingleEntityResolverModule1.clear()
		end,
		dispose = function()
			-- upvalues: SingleEntityResolverModule (copy), SingleEntityResolverModule1 (copy)
			SingleEntityResolverModule.dispose()
			SingleEntityResolverModule1.dispose()
		end
	}
end