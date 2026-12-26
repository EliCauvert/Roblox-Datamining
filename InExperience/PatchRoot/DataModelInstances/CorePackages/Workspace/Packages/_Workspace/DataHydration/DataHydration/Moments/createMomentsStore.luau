-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local HttpClientModule = require(script:FindFirstAncestor("DataHydration").Parent.HttpClient)
local _ = require(script.Parent.MomentsStoreTypes)
local FetchMomentsByIdsModule = require(script.Parent.Requests.fetchMomentsByIds)

return function(p1)
	-- upvalues: HttpClientModule (copy), FetchMomentsByIdsModule (copy)
	local p2 = p1 or {}
	
	return {
		getMomentsByIds = function(p3, p4)
			-- upvalues: HttpClientModule (upval), FetchMomentsByIdsModule (upval), p2 (copy)
			return HttpClientModule.asPromise(FetchMomentsByIdsModule(p3, p2.network, p4))
		end
	}
end