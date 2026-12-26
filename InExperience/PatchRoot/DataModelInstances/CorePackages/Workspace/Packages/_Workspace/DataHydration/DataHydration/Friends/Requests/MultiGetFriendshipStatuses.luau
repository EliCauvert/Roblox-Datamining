-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local HttpService = game:GetService("HttpService")
local DataHydration = script:FindFirstAncestor("DataHydration")
local Url = require(DataHydration.Parent.Http).Url
local MyHttpRequestModule = require(DataHydration.Friends.Networking.myHttpRequest)

local function isNumericUserId(Text: string): boolean --[[ Line: 21 | Recovered 1 call inlined by the compiler ]]
	return string.match(Text, "^%d+$") ~= nil
end

return function(p1, List)
	-- upvalues: HttpService (copy), Url (copy), MyHttpRequestModule (copy), isNumericUserId (copy)
	local List1 = {}
	
	for _, Value in List do
		if isNumericUserId(Value) then
			table.insert(List1, Value)
		end
	end
	return MyHttpRequestModule(string.format("%s/users/%s/friends/statuses?userIds=%s", Url.FRIEND_URL, tostring(p1), (HttpService:UrlEncode(table.concat(List1, ",")))), "GET"):andThen(function(Result)
		return if Result then Result.responseBody else nil
	end)
end