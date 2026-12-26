-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local UsersUrlModule = require(script.Parent.Parent.USERS_URL)

return function(p1)
	-- upvalues: UsersUrlModule (copy)
	return p1.roduxNetworking.GET({ Name = "GetDisplayNameValidation" }, function(Callback, p2, DisplayName)
		-- upvalues: UsersUrlModule (upval)
		return Callback(UsersUrlModule):path("v1"):path("users"):id(p2):path("display-names"):path("validate"):queryArgs({ displayName = DisplayName })
	end)
end