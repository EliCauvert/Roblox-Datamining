-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local HttpService = game:GetService("HttpService")
local Url = require(script:FindFirstAncestor("PioneerInviteFilter").Parent.Http).Url

return function(Callback, LinkId, LinkType)
	-- upvalues: HttpService (copy), Url (copy)
	return Callback(string.format("%ssharelinks/v1/resolve-link", Url.APIS_URL), "POST", {
		postBody = HttpService:JSONEncode({ linkId = LinkId, linkType = LinkType })
	})
end