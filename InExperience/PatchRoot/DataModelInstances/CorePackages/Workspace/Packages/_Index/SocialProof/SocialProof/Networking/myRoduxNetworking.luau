-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local SocialProof = script:FindFirstAncestor("SocialProof")
local Parent = SocialProof.Parent
local HttpRequestModule = require(Parent.HttpRequest)
local RoduxNetworkingModule = require(Parent.RoduxNetworking)
local RoduxKey = require(SocialProof.Common.Constants).RODUX_KEY
local NewResult = require(Parent.Lumberyak).Logger.new(nil, RoduxKey):new(RoduxKey .. " Networking")

return (RoduxNetworkingModule.config({
	keyPath = RoduxKey .. ".NetworkStatus",
	networkImpl = HttpRequestModule.config({
		requestFunction = function(p1, p2, p3)
			-- upvalues: NewResult (copy), HttpRequestModule (copy)
			NewResult:info("Fetching: {}", string.format("[ requestMethod = %q, url = %q ]", p2, p1))
			
			return HttpRequestModule.requestFunctions.RequestInternal(p1, p2, p3)
		end,
		postRequestFunction = function(p1, p2)
			-- upvalues: NewResult (copy)
			NewResult:debug("Returned: {}", string.format("[ requestMethod = %q, url = %q, statusCode = %s ]", p2.requestMethod, p2.url, p1.StatusCode))
		end
	})
}))