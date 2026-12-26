-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local CorePackages = game:GetService("CorePackages")
local FFlagTopBarSignalizeHealthBar = require(CorePackages.Workspace.Packages.CoreGuiCommon).Flags.FFlagTopBarSignalizeHealthBar
local MakeActionCreatorFunction = require(CorePackages.Packages.Rodux).makeActionCreator

return if FFlagTopBarSignalizeHealthBar then nil else MakeActionCreatorFunction(script.Name, function(Health, MaxHealth)
	return { health = Health, maxHealth = MaxHealth }
end)