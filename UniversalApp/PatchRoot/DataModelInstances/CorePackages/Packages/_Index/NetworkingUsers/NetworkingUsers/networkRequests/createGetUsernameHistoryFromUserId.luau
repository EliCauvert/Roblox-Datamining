-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local UsersUrlModule = require(script.Parent.Parent.USERS_URL)

return function(p1)
	-- upvalues: UsersUrlModule (copy)
	return p1.roduxNetworking.GET({ Name = "GetUsernameHistoryFromUserId" }, function(Callback, p2)
		-- upvalues: UsersUrlModule (upval)
		return Callback(UsersUrlModule):path("v1"):path("users"):id(p2):path("username-history")
	end)
end