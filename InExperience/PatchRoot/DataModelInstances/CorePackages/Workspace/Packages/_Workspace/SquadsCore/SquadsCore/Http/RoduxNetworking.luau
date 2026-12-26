-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("SquadsCore").Parent
local HttpRequestModule = require(Parent.HttpRequest)
local RoduxNetworkingModule = require(Parent.RoduxNetworking)
local Logger = require(Parent.Loggers).Logger
local SquadsCore = Logger.new(Logger, "SquadsCore")

return RoduxNetworkingModule.config({
	keyPath = "Squad.NetworkStatus",
	networkImpl = HttpRequestModule.config({
		requestFunction = function(p1, p2, p3)
			-- upvalues: SquadsCore (copy), HttpRequestModule (copy)
			SquadsCore:info("Fetching: {}", string.format("[ requestMethod = %q, url = %q ]", p2, p1))
			
			return HttpRequestModule.requestFunctions.RequestInternal(p1, p2, p3)
		end,
		postRequestFunction = function(p1, p2)
			-- upvalues: SquadsCore (copy)
			SquadsCore:debug("Returned: {}", string.format("[ requestMethod = %q, url = %q, statusCode = %s, body = %s ]", p2.requestMethod, p2.url, p1.StatusCode, p1.Body))
		end,
		maxRetryCount = game:DefineFastInt("SquadHttpRetryCount", 3)
	})
})