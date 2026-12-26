-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script.Parent.Parent
local _ = require(Parent.Types.networkRequestsTypes)
local AccountSettingsUrlModule = require(Parent.ACCOUNT_SETTINGS_URL)

return function(p1)
	-- upvalues: AccountSettingsUrlModule (copy)
	return p1.roduxNetworking.GET({ Name = "GetEmailSettings" }, function(Callback)
		-- upvalues: AccountSettingsUrlModule (upval)
		return Callback(AccountSettingsUrlModule):path("v1"):path("email")
	end)
end