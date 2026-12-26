-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local PromiseModule = require(Parent.Promise)
local Url = require(Parent.Http).Url
local MyHttpRequestModule = require(DataHydration.Friends.Networking.myHttpRequest)

return function(p1)
	-- upvalues: PromiseModule (copy), Url (copy), MyHttpRequestModule (copy)
	if p1 == nil or tostring(p1) == "" then
		return PromiseModule.reject("GetFriendsCountFromUserId called with nil userId")
	else
		return MyHttpRequestModule(string.format("%s/users/%s/friends/count", Url.FRIEND_URL, (tostring(p1))), "GET"):andThen(function(Result)
			return if Result then Result.responseBody else nil
		end)
	end
end