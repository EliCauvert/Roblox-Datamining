-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local InGameMenuDependenciesModule = require(game:GetService("CorePackages").Packages.InGameMenuDependencies)
local Cryo = InGameMenuDependenciesModule.Cryo
local Rodux = InGameMenuDependenciesModule.Rodux
local Parent = script.Parent.Parent

return Rodux.createReducer({ dialogOpen = false, enabled = true, customCallback = nil }, {
	[require(Parent.Actions.SetRespawning).name] = function(p1, p2)
		-- upvalues: Cryo (copy)
		return Cryo.Dictionary.join(p1, { dialogOpen = p2.respawning })
	end,
	[require(Parent.Actions.SetMenuOpen).name] = function(p1, p2)
		-- upvalues: Cryo (copy)
		if p2.menuOpen then
			return p1
		else
			return Cryo.Dictionary.join(p1, { dialogOpen = false })
		end
	end,
	[require(Parent.Actions.SetCurrentPage).name] = function(p1, _)
		-- upvalues: Cryo (copy)
		return Cryo.Dictionary.join(p1, { dialogOpen = false })
	end,
	[require(Parent.Actions.SetRespawnBehavior).name] = function(p1, p2)
		return {
			customCallback = p2.customCallback,
			enabled = p2.respawnEnabled,
			dialogOpen = if p2.respawnEnabled then p1.dialogOpen else false
		}
	end
})