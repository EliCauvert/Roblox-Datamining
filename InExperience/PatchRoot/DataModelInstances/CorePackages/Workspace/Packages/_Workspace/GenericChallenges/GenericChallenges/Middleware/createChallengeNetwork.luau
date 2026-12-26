-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local HttpClientModule = require(script:FindFirstAncestor("GenericChallenges").Parent.HttpClient)
local ChallengeNetworkWrapperModule = require(script.Parent.ChallengeNetworkWrapper)
local _ = require(script.Parent.InterceptChallenge)

return function(p1, p2)
	-- upvalues: HttpClientModule (copy), ChallengeNetworkWrapperModule (copy)
	return ChallengeNetworkWrapperModule(p2 or HttpClientModule.withRetry(HttpClientModule.createRequestInternalNetwork()), p1)
end