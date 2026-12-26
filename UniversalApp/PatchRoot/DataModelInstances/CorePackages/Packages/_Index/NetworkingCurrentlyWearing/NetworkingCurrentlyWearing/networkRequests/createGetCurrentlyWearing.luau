-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local AvatarUrlModule = require(script.Parent.Parent.AVATAR_URL)

return function(p1)
	-- upvalues: AvatarUrlModule (copy)
	return p1.roduxNetworking.GET({ Name = "GetCurrentlyWearing" }, function(Callback, p2)
		-- upvalues: AvatarUrlModule (upval)
		return Callback(AvatarUrlModule):path("v1"):path("users"):id(p2):path("currently-wearing")
	end)
end