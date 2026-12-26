-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Url = require(script:FindFirstAncestor("FriendsMenu").Parent.Http).Url

return function(Callback, p1, Query, Limit, Cursor)
	-- upvalues: Url (copy)
	local QueryString = Url:makeQueryString({ query = Query, cursor = Cursor, limit = Limit })
	
	return Callback(string.format("%s/users/%s/friends/search?%s", Url.FRIEND_URL, p1, QueryString), "GET")
end