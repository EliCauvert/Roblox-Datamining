-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local HttpModule = require(script:FindFirstAncestor("BulkPurchaseApp").Parent.Http)

return function(Callback)
	-- upvalues: HttpModule (copy)
	return Callback(("%s/users/authenticated/app-launch-info"):format(HttpModule.Url.USERS_URL), "GET")
end