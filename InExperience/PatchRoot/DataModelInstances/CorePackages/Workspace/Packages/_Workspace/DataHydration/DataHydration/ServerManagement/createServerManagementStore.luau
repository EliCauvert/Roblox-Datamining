-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local _ = require(DataHydration.Parent.HttpClient)
local CreateSingleEntityResolverModule = require(DataHydration.createSingleEntityResolver)
local FetchServerManagementModule = require(script.Parent.fetchServerManagement)
local _ = require(script.Parent.ServerManagementStoreTypes)

return function(p1)
	-- upvalues: CreateSingleEntityResolverModule (copy), FetchServerManagementModule (copy)
	local p2 = p1 or {}
	local Data = { network = p2.network, baseUrl = p2.baseUrl }
	local SingleEntityResolverModule = CreateSingleEntityResolverModule(function(p3)
		-- upvalues: FetchServerManagementModule (upval), Data (copy)
		return FetchServerManagementModule.fetchListRestartStatuses(p3, Data)
	end)
	local SingleEntityResolverModule1 = CreateSingleEntityResolverModule(function(p3)
		-- upvalues: FetchServerManagementModule (upval), Data (copy)
		return FetchServerManagementModule.fetchForecastRestart(p3, Data)
	end)
	
	return {
		getRestartStatuses = SingleEntityResolverModule.get,
		fetchRestartStatuses = SingleEntityResolverModule.fetch,
		getAndFetchRestartStatuses = SingleEntityResolverModule.getAndFetch,
		getForecast = SingleEntityResolverModule1.get,
		fetchForecast = SingleEntityResolverModule1.fetch,
		getAndFetchForecast = SingleEntityResolverModule1.getAndFetch,
		launchRestart = function(p3, p4)
			-- upvalues: FetchServerManagementModule (upval), Data (copy), SingleEntityResolverModule (copy)
			return FetchServerManagementModule.launchRestart(p3, p4, Data):andThen(function(Result)
				-- upvalues: SingleEntityResolverModule (upval), p3 (copy)
				SingleEntityResolverModule.fetch(p3)
				
				return Result
			end)
		end,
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