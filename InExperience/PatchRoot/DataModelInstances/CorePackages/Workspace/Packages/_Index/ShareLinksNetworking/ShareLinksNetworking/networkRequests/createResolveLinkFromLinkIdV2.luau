-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent.Parent
local ApiUrlModule = require(Parent.API_URL)
local _ = require(Parent.networkingShareLinkTypes)

return function(p1)
	-- upvalues: ApiUrlModule (copy)
	return (p1.roduxNetworking.POST("resolve", function(Callback, p2)
		-- upvalues: ApiUrlModule (upval)
		return Callback(ApiUrlModule):path("deeplinks"):path("v2"):path("resolve"):body({ linkId = p2.linkId, skipFilterCheck = p2.skipFilterCheck })
	end))
end