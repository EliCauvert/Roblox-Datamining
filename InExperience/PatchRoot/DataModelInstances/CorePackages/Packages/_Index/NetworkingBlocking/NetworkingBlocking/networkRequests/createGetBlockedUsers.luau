-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local AccountSettingsUrlModule = require(script.Parent.Parent.ACCOUNT_SETTINGS_URL)

return function(p1)
	-- upvalues: AccountSettingsUrlModule (copy)
	return p1.roduxNetworking.GET({ Name = "GetBlockedUsers" }, function(Callback, p2)
		-- upvalues: AccountSettingsUrlModule (upval)
		return Callback(AccountSettingsUrlModule, { currentUserId = p2 and p2.currentUserId or nil }):path("v1"):path("users"):path("get-detailed-blocked-users")
	end)
end