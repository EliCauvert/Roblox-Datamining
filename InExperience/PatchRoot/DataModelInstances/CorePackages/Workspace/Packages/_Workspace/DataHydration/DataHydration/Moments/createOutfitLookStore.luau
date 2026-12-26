-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local CreateSingleEntityResolverModule = require(DataHydration.createSingleEntityResolver)
local _ = require(DataHydration.DataHydrationTypes)
local FetchLookByOutfitModule = require(script.Parent.Requests.fetchLookByOutfit)

return function(p1)
	-- upvalues: CreateSingleEntityResolverModule (copy), FetchLookByOutfitModule (copy)
	local SingleEntityResolverModule = CreateSingleEntityResolverModule(function(p2)
		-- upvalues: FetchLookByOutfitModule (upval), p1 (copy)
		return FetchLookByOutfitModule(p2, p1)
	end, { resolver = { replaceItems = true } })
	
	return {
		getCachedLookByOutfit = SingleEntityResolverModule.get,
		getAndFetchLookByOutfit = SingleEntityResolverModule.getAndFetch,
		clear = SingleEntityResolverModule.clear,
		dispose = SingleEntityResolverModule.dispose
	}
end