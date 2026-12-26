-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local IsConnectDropdownEnabledModule = require(script.Parent.isConnectDropdownEnabled)
local GetFFlagIsSquadEnabledFunction = require(game:GetService("CorePackages").Workspace.Packages.SharedFlags).GetFFlagIsSquadEnabled

return function()
	-- upvalues: IsConnectDropdownEnabledModule (copy), GetFFlagIsSquadEnabledFunction (copy)
	return IsConnectDropdownEnabledModule() and GetFFlagIsSquadEnabledFunction()
end