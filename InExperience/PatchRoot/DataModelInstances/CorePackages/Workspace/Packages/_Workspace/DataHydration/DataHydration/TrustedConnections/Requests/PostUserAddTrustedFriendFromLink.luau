-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local HttpService = game:GetService("HttpService")
local DataHydration = script:FindFirstAncestor("DataHydration")
local Url = require(DataHydration.Parent.Http).Url
local MyHttpRequestModule = require(DataHydration.TrustedConnections.Networking.myHttpRequest)

return function(p1, Tokens)
	-- upvalues: Url (copy), MyHttpRequestModule (copy), HttpService (copy)
	return MyHttpRequestModule(string.format("%s/users/%s/add-trusted-friend-from-link", Url.FRIEND_URL, (tostring(p1))), "POST", { postBody = HttpService:JSONEncode({ Tokens = Tokens }) })
end