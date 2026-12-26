-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local UseAppPolicyFunction = require(Parent.UniversalAppPolicy).useAppPolicy
local FFlagProfilePlatformEnableCurrencyTransfer = require(Parent.SharedFlags).FFlagProfilePlatformEnableCurrencyTransfer

return function()
	-- upvalues: UseAppPolicyFunction (copy), FFlagProfilePlatformEnableCurrencyTransfer (copy)
	return UseAppPolicyFunction(function(p1)
		-- upvalues: FFlagProfilePlatformEnableCurrencyTransfer (upval)
		return if FFlagProfilePlatformEnableCurrencyTransfer then p1.getCanRenderTransferOnProfile() else false
	end)
end