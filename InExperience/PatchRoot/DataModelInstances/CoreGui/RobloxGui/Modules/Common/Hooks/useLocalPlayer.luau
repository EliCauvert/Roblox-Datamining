-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Players = game:GetService("Players")
local UsePropertyFunction = require(game:GetService("CorePackages").Workspace.Packages.GuiObjectUtils).useProperty

return function()
	-- upvalues: UsePropertyFunction (copy), Players (copy)
	return UsePropertyFunction(Players, "LocalPlayer")
end