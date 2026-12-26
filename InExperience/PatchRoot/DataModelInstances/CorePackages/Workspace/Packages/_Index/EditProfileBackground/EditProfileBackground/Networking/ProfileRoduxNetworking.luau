-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("EditProfileBackground").Parent
local LuaSocialLibrariesDepsModule = require(Parent.LuaSocialLibrariesDeps)
local RoduxNetworking = LuaSocialLibrariesDepsModule.RoduxNetworking
local HttpRequest = LuaSocialLibrariesDepsModule.httpRequest
local EditProfileBackgroundNetworking = require(Parent.Lumberyak).Logger.new(nil, "EditProfileBackground"):new("EditProfileBackground Networking")

return (RoduxNetworking.config({
	keyPath = "EditProfileBackground.networkStatus",
	networkImpl = HttpRequest.config({
		requestFunction = function(p1, p2, p3)
			-- upvalues: EditProfileBackgroundNetworking (copy), HttpRequest (copy)
			EditProfileBackgroundNetworking:info("Fetching: {}", string.format("[ requestMethod = %q, url = %q ]", p2, p1))
			
			return HttpRequest.requestFunctions.RequestInternal(p1, p2, p3)
		end,
		postRequestFunction = function(p1, p2)
			-- upvalues: EditProfileBackgroundNetworking (copy)
			EditProfileBackgroundNetworking:debug("Returned: {}", string.format("[ requestMethod = %q, url = %q, statusCode = %s, body = %s ]", p2.requestMethod, p2.url, p1.StatusCode, p1.Body))
		end,
		maxRetryCount = game:DefineFastInt("EditProfileBackgroundHttpRetryCount", 3)
	})
}))