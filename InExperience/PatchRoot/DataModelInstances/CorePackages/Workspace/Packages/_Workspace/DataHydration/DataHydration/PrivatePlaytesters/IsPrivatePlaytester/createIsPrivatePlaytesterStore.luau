-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local _ = require(DataHydration.Parent.HttpClient)
local CreateSingleEntityResolverModule = require(DataHydration.createSingleEntityResolver)
local FetchIsPrivatePlaytesterModule = require(script.Parent.fetchIsPrivatePlaytester)
local _ = require(script.Parent.IsPrivatePlaytesterStoreTypes)

return function(p1)
	-- upvalues: CreateSingleEntityResolverModule (copy), FetchIsPrivatePlaytesterModule (copy)
	local p2 = p1 or {}
	local Data = { network = p2.network, baseUrl = p2.baseUrl }
	local SingleEntityResolverModule = CreateSingleEntityResolverModule(function(p3)
		-- upvalues: FetchIsPrivatePlaytesterModule (upval), Data (copy)
		return FetchIsPrivatePlaytesterModule(p3, Data)
	end)
	
	return {
		get = SingleEntityResolverModule.get,
		fetch = SingleEntityResolverModule.fetch,
		getAndFetch = SingleEntityResolverModule.getAndFetch,
		update = SingleEntityResolverModule.update,
		clear = SingleEntityResolverModule.clear,
		dispose = SingleEntityResolverModule.dispose
	}
end