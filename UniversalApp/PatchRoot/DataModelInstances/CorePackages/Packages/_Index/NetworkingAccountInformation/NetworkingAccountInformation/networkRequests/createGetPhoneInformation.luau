-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent.Parent
local _ = require(Parent.Types.networkRequestsTypes)
local AccountInformationUrlModule = require(Parent.ACCOUNT_INFORMATION_URL)

return function(p1)
	-- upvalues: AccountInformationUrlModule (copy)
	return p1.roduxNetworking.GET({ Name = "GetPhoneInformation" }, function(Callback)
		-- upvalues: AccountInformationUrlModule (upval)
		return Callback(AccountInformationUrlModule):path("v1"):path("phone")
	end)
end