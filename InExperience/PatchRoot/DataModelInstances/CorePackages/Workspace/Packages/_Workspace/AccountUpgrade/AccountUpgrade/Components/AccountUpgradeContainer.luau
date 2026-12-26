-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local ReactModule = require(AccountUpgrade.Parent.React)
local AccountUpgradeViewModule = require(script.Parent.AccountUpgradeView)
local UseAccountUpgradeViewModelModule = require(script.Parent.useAccountUpgradeViewModel)
local FFlagEnableDesktopSsoSignupDialogModule = require(AccountUpgrade.Flags.FFlagEnableDesktopSsoSignupDialog)

return function(p1)
	-- upvalues: UseAccountUpgradeViewModelModule (copy), FFlagEnableDesktopSsoSignupDialogModule (copy), ReactModule (copy), AccountUpgradeViewModule (copy)
	local UseAccountUpgradeViewModelModuleResult = UseAccountUpgradeViewModelModule(p1)
	
	if FFlagEnableDesktopSsoSignupDialogModule and p1.isHidden then
		return nil
	else
		return ReactModule.createElement(AccountUpgradeViewModule, UseAccountUpgradeViewModelModuleResult)
	end
end