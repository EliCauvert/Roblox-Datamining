-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script.Parent.Parent.Parent
local LuaSocialLibrariesDepsModule = require(Parent.LuaSocialLibrariesDeps)
local LumberyakModule = require(Parent.Lumberyak)
local ShareLinksNetworkingModule = require(Parent.ShareLinksNetworking)
local ShareLinksRoduxModule = require(Parent.ShareLinksRodux)
local RoduxNetworking = LuaSocialLibrariesDepsModule.RoduxNetworking
local HttpRequest = LuaSocialLibrariesDepsModule.httpRequest
local ShareGameNetworking = LumberyakModule.Logger.new(nil, "ShareGame"):new("ShareGame Networking")
local ConfigResult = RoduxNetworking.config({
	keyPath = "NetworkStatus",
	networkImpl = HttpRequest.config({
		requestFunction = function(p1, p2, p3)
			-- upvalues: ShareGameNetworking (copy), HttpRequest (copy)
			ShareGameNetworking:info("Fetching: {}", string.format("[ requestMethod = %q, url = %q ]", p2, p1))
			
			return HttpRequest.requestFunctions.HttpRbxApi(p1, p2, p3)
		end,
		postRequestFunction = function(p1, p2)
			-- upvalues: ShareGameNetworking (copy)
			ShareGameNetworking:debug("Returned: {}", string.format("[ requestMethod = %q, url = %q, statusCode = %s, body = %s ]", p2.requestMethod, p2.url, p1.StatusCode, p1.Body))
		end,
		maxRetryCount = game:DefineFastInt("ShareGameHttpRetryCount", 3)
	})
})

return {
	ShareLinksRodux = ShareLinksRoduxModule.config({ keyPath = "ShareGame.ShareLinks" }),
	RoduxNetworking = ConfigResult,
	ShareLinksNetworking = ShareLinksNetworkingModule.config({ roduxNetworking = ConfigResult })
}