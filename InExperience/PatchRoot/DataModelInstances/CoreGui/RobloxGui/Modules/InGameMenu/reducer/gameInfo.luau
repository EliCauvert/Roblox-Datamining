-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local InGameMenuDependenciesModule = require(game:GetService("CorePackages").Packages.InGameMenuDependencies)
local Cryo = InGameMenuDependenciesModule.Cryo

return InGameMenuDependenciesModule.Rodux.createReducer({ name = "Game", description = "" }, {
	[require(script.Parent.Parent.Actions.SetGameNameAndDescription).name] = function(p1, p2)
		-- upvalues: Cryo (copy)
		return Cryo.Dictionary.join(p1, { name = p2.gameName, description = p2.gameDescription })
	end
})