-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local HttpClientModule = require(script:FindFirstAncestor("DataHydration").Parent.HttpClient)
local _ = require(script.Parent.MomentsStoreTypes)
local FetchFollowingMomentsModule = require(script.Parent.Requests.fetchFollowingMoments)

return function(p1)
	-- upvalues: HttpClientModule (copy), FetchFollowingMomentsModule (copy)
	local p2 = p1 or {}
	
	return {
		getFollowing = function(p3)
			-- upvalues: HttpClientModule (upval), FetchFollowingMomentsModule (upval), p2 (copy)
			return HttpClientModule.asPromise(FetchFollowingMomentsModule(p3, p2.network))
		end,
		clear = function() end,
		dispose = function() end
	}
end