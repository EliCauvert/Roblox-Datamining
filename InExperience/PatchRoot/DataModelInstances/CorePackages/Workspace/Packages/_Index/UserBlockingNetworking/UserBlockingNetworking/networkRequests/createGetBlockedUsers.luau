-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ApiUrlModule = require(script.Parent.Parent.API_URL)

return function(p1)
	-- upvalues: ApiUrlModule (copy)
	return p1.roduxNetworking.GET("GetBlockedUsers", function(Callback, p2)
		-- upvalues: ApiUrlModule (upval)
		return Callback(ApiUrlModule, { currentUserId = p2 and p2.currentUserId or nil }):path("user-blocking-api"):path("v1"):path("users"):path("get-blocked-users"):queryArgs({
			cursor = p2 and p2.cursor or nil,
			count = p2 and p2.count or nil
		})
	end)
end