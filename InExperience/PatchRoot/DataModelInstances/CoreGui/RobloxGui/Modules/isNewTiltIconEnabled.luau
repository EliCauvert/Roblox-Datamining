-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local IsNewInGameMenuEnabledModule = require(game:GetService("CoreGui"):WaitForChild("RobloxGui").Modules.isNewInGameMenuEnabled)
local EnabledFunction = require(game:GetService("CorePackages").Workspace.Packages.Chrome).Enabled

return function(): boolean
	-- upvalues: EnabledFunction (copy), IsNewInGameMenuEnabledModule (copy)
	return EnabledFunction() and not IsNewInGameMenuEnabledModule()
end