-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ApiUrlModule = require(script.Parent.Parent.API_URL)

return function(p1)
	-- upvalues: ApiUrlModule (copy)
	return p1.roduxNetworking.GET("GetPostsByUserId", function(Callback)
		-- upvalues: ApiUrlModule (upval)
		return Callback(ApiUrlModule):path("posts-api"):path("v1"):path("content-posts"):path("getActiveCategories")
	end)
end