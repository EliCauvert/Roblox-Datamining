-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local HttpRequest = require(script:FindFirstAncestor("UserSearch").Parent.LuaSocialLibrariesDeps).httpRequest
local MigrateUserSearchHttpRequestToRequestInternal = game:DefineFastFlag("MigrateUserSearchHttpRequestToRequestInternal", false)

return (HttpRequest.config({
	requestFunction = function(p1, p2, p3)
		-- upvalues: MigrateUserSearchHttpRequestToRequestInternal (copy), HttpRequest (copy)
		if MigrateUserSearchHttpRequestToRequestInternal then
			return HttpRequest.requestFunctions.RequestInternal(p1, p2, p3)
		else
			return HttpRequest.requestFunctions.HttpRbxApi(p1, p2, p3)
		end
	end,
	maxRetryCount = game:DefineFastInt("UserSearchHttpRetryCount", 3)
}))