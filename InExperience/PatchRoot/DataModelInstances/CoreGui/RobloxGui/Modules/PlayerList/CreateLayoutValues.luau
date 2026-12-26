-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local PlayerListModule = require(game:GetService("CorePackages").Workspace.Packages.PlayerList)
local ConstantsModule = require(script.Parent.Parent.TopBar.Constants)
local CreateLayoutValuesFunction = PlayerListModule.Common.CreateLayoutValues

return function(p1)
	-- upvalues: CreateLayoutValuesFunction (copy), ConstantsModule (copy)
	return CreateLayoutValuesFunction(p1, ConstantsModule)
end