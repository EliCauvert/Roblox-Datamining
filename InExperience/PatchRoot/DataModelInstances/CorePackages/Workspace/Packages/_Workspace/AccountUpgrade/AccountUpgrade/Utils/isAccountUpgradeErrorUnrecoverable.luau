-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local AccountUpgradeErrorModule = require(script:FindFirstAncestor("AccountUpgrade").AccountUpgradeError)
local Set = {
	[AccountUpgradeErrorModule.AccountUpgradeDisabled] = true,
	[AccountUpgradeErrorModule.NotEligible] = true,
	[AccountUpgradeErrorModule.InvalidUpgradeType] = true,
	[AccountUpgradeErrorModule.FieldNotAllowedForUpgradeType] = true,
	[AccountUpgradeErrorModule.BirthdayRequired] = true,
	[AccountUpgradeErrorModule.AccountAlreadyUpgraded] = true
}

return function(p1): boolean
	-- upvalues: Set (copy)
	return p1 ~= nil and Set[p1] == true
end