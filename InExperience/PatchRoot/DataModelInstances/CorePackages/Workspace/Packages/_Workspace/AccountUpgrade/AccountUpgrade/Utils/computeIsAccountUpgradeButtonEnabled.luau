-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local InputValidity = require(AccountUpgrade.Parent.AuthCommon).Enums.InputValidity
local AccountUpgradeFieldModule = require(AccountUpgrade.AccountUpgradeField)
local List = {
	AccountUpgradeFieldModule.Birthday,
	AccountUpgradeFieldModule.Username,
	AccountUpgradeFieldModule.Password
}

return function(p1): boolean
	-- upvalues: List (copy), AccountUpgradeFieldModule (copy), InputValidity (copy)
	if p1.isSubmitting then
		return false
	end
	local T = {}
	
	for _, Value in ipairs(p1.requiredFields or List) do
		T[Value] = true
	end
	if T[AccountUpgradeFieldModule.Birthday] and p1.birthday == nil then
		return false
	else
		local Username = p1.username or ""
		local Password = p1.password or ""
		local Email = p1.email or ""
		
		return (not T[AccountUpgradeFieldModule.Username] or Username ~= "" and p1.usernameValid == InputValidity.Valid) and ((not T[AccountUpgradeFieldModule.Password] or Password ~= "" and p1.passwordValid == InputValidity.Valid) and (Email == "" or p1.emailValid == true))
	end
end