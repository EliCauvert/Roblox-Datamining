-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ApiUrlModule = require(script.Parent.Parent.API_URL)

return function(p1)
	-- upvalues: ApiUrlModule (copy)
	return p1.roduxNetworking.GET("GetPostsByCursor", function(Callback, p2)
		-- upvalues: ApiUrlModule (upval)
		return Callback(ApiUrlModule):path("posts-api"):path("v1"):path("content-posts"):path("findByUser"):queryArgs({
			cursor = p2.cursor,
			sortOrder = p2.sortOrder,
			userId = p2.userId
		})
	end)
end