-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script.Parent.networkingShareLinkTypes)
local NetworkRequests = script.Parent.networkRequests
local CreateGenerateLinkModule = require(NetworkRequests.createGenerateLink)
local CreateGetOrGenerateLinkModule = require(NetworkRequests.createGetOrGenerateLink)
local CreateResolveLinkFromLinkIdModule = require(NetworkRequests.createResolveLinkFromLinkId)

return function(p1)
	-- upvalues: CreateResolveLinkFromLinkIdModule (copy), CreateGenerateLinkModule (copy), CreateGetOrGenerateLinkModule (copy)
	return {
		ResolveLinkFromLinkId = CreateResolveLinkFromLinkIdModule(p1),
		GenerateLink = CreateGenerateLinkModule(p1),
		GetOrGenerateLink = CreateGetOrGenerateLinkModule(p1)
	}
end