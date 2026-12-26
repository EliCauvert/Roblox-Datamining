-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local _ = require(DataHydration.Parent.HttpClient)
local FetchUniverseCreateModule = require(script.Parent.fetchUniverseCreate)
local _ = require(script.Parent.UniverseCreateStoreTypes)
local UniverseSearchModule = require(DataHydration.UniverseSearch)

return function(p1)
	-- upvalues: UniverseSearchModule (copy), FetchUniverseCreateModule (copy)
	local p2 = p1 or {}
	local GetSearchStore = p2.getSearchStore or function()
		-- upvalues: UniverseSearchModule (upval)
		return UniverseSearchModule.getUniverseSearchStore()
	end
	
	return {
		createUniverse = function(p3)
			-- upvalues: FetchUniverseCreateModule (upval), p2 (copy), GetSearchStore (copy)
			return FetchUniverseCreateModule(p3, { network = p2.network, baseUrl = p2.baseUrl }):andThen(function(Result)
				-- upvalues: GetSearchStore (upval)
				GetSearchStore().invalidateAll()
				
				return Result
			end)
		end
	}
end