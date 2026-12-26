-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AliasUrlModule = require(script.Parent.Parent.ALIAS_URL)
local _ = require(script.Parent.Parent.networkingAliasesTypes)

return function(p1)
	-- upvalues: AliasUrlModule (copy)
	return p1.roduxNetworking.POST({ Name = "SetUserTag" }, function(Callback, TargetUserId, UserTag)
		-- upvalues: AliasUrlModule (upval)
		return Callback(AliasUrlModule):path("v1"):path("user"):path("tag"):body({ targetUserId = TargetUserId, userTag = UserTag })
	end)
end