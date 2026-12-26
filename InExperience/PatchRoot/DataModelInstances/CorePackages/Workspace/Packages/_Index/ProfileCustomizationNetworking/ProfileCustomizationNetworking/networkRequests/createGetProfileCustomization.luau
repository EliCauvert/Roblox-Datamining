-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ApiUrlModule = require(script.Parent.Parent.API_URL)

return function(p1)
	-- upvalues: ApiUrlModule (copy)
	return p1.roduxNetworking.POST("GetProfileCustomization", function(Callback, p2)
		-- upvalues: ApiUrlModule (upval)
		return Callback(ApiUrlModule):path("profile-platform-api"):path("v1"):path("profiles"):path("customization"):path("get"):body({ profileEntities = { p2.profileEntity } })
	end)
end