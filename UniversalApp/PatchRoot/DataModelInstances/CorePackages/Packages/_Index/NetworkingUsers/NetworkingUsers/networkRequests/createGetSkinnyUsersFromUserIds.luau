-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local UsersUrlModule = require(script.Parent.Parent.USERS_URL)

return function(p1)
	-- upvalues: UsersUrlModule (copy)
	return p1.roduxNetworking.POST({ Name = "GetSkinnyUsersFromUserIds" }, function(Callback, UserIds)
		-- upvalues: UsersUrlModule (upval)
		return Callback(UsersUrlModule):path("v1"):path("users"):body({ userIds = UserIds })
	end)
end