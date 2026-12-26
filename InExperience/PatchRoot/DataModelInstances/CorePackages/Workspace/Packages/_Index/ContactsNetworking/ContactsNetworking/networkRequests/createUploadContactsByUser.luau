-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent.Parent
local ApiUrlModule = require(Parent.API_URL)
local _ = require(Parent.Types.networkRequestsTypes)

return function(p1)
	-- upvalues: ApiUrlModule (copy)
	return p1.roduxNetworking.POST("UploadContactsByUser", function(Callback, p2)
		-- upvalues: ApiUrlModule (upval)
		return Callback(ApiUrlModule):path("contacts-api"):path("v1"):path("contacts"):body({
			countryCode = p2.countryCode,
			contacts = p2.contacts,
			source = p2.source
		})
	end)
end