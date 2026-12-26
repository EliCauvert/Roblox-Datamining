-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local _ = require(DataHydration.Parent.HttpClient)
local CreateSingleEntityResolverModule = require(DataHydration.createSingleEntityResolver)
local FetchPlaceMediaModule = require(script.Parent.fetchPlaceMedia)
local _ = require(script.Parent.PlaceMediaStoreTypes)

return function(p1)
	-- upvalues: CreateSingleEntityResolverModule (copy), FetchPlaceMediaModule (copy)
	local p2 = p1 or {}
	local Data = { network = p2.network, baseUrl = p2.baseUrl }
	local SingleEntityResolverModule = CreateSingleEntityResolverModule(function(p3)
		-- upvalues: FetchPlaceMediaModule (upval), Data (copy)
		return FetchPlaceMediaModule.fetchMedia(p3, Data)
	end)
	
	return {
		getMedia = SingleEntityResolverModule.get,
		fetchMedia = SingleEntityResolverModule.fetch,
		getAndFetchMedia = SingleEntityResolverModule.getAndFetch,
		updateMedia = SingleEntityResolverModule.update,
		clear = SingleEntityResolverModule.clear,
		dispose = SingleEntityResolverModule.dispose
	}
end