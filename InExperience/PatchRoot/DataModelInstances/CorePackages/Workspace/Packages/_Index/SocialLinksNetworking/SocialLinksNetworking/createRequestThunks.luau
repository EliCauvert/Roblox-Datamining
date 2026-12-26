-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local NetworkRequests = script.Parent.networkRequests
local CreateGetSocialLinksModule = require(NetworkRequests.createGetSocialLinks)
local CreateGetSelfSocialLinksModule = require(NetworkRequests.createGetSelfSocialLinks)
local CreateSetSocialLinksModule = require(NetworkRequests.createSetSocialLinks)

return function(p1)
	-- upvalues: CreateGetSocialLinksModule (copy), CreateGetSelfSocialLinksModule (copy), CreateSetSocialLinksModule (copy)
	return {
		GetSocialLinks = CreateGetSocialLinksModule(p1),
		GetSelfSocialLinks = CreateGetSelfSocialLinksModule(p1),
		SetSocialLinks = CreateSetSocialLinksModule(p1)
	}
end