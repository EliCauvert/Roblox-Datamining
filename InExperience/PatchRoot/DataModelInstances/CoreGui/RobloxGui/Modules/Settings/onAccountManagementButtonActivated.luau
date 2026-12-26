-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local AccountSettingsEntryPointsModule = require(game:GetService("CorePackages").Workspace.Packages.AccountSettingsEntryPoints)

return function(Callback: (any, any, any) -> (), p1)
	-- upvalues: AccountSettingsEntryPointsModule (copy)
	(p1 and p1.openAccountSettings or AccountSettingsEntryPointsModule.openAccountSettings)(AccountSettingsEntryPointsModule.Page.AccountDataDeactivationAndDeletion, { surfaceKey = "InExperienceSettings" })
	
	if Callback then
		Callback("account_management", "", "pressed")
	end
end