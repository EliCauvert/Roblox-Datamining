-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local UrlModule = require(script.Parent.Parent.Url)

return function(Callback, p1, UserSort)
	-- upvalues: UrlModule (copy)
	local QueryString = UrlModule:makeQueryString({ userSort = UserSort })
	
	return Callback(string.format("%s/users/%s/friends?%s", UrlModule.FRIEND_URL, p1, QueryString), "GET")
end