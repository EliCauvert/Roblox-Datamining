-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local HttpService = game:GetService("HttpService")
local DataHydration = script:FindFirstAncestor("DataHydration")
local Url = require(DataHydration.Parent.Http).Url
local MyHttpRequestModule = require(DataHydration.TrustedConnections.Networking.myHttpRequest)
local GetLocalPlayerUserIdFunction = require(DataHydration.DataHydrationUtils).getLocalPlayerUserId

return function(List)
	-- upvalues: GetLocalPlayerUserIdFunction (copy), HttpService (copy), Url (copy), MyHttpRequestModule (copy)
	local LocalPlayerUserId = GetLocalPlayerUserIdFunction()
	
	return MyHttpRequestModule(string.format("%s/user/%s/multiget-are-trusted-friends?userids=%s", Url.FRIEND_URL, tostring(LocalPlayerUserId), (HttpService:UrlEncode(table.concat(List, ",")))), "GET"):andThen(function(Result)
		return Result and (Result.responseBody and Result.responseBody.trustedFriendsId)
	end)
end