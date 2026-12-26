-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local CorePackages = game:GetService("CorePackages")
local RoduxModule = require(CorePackages.Packages.Rodux)
local CryoModule = require(CorePackages.Packages.Cryo)
local Actions = script.Parent.Parent.Actions

return (RoduxModule.createReducer({}, {
	[require(Actions.AddTeam).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.List.join(p1, { p2.team })
	end,
	[require(Actions.RemoveTeam).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.List.filter(p1, function(Team): boolean
			-- upvalues: p2 (copy)
			return Team ~= p2.team
		end)
	end
}))