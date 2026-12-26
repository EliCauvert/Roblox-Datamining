-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local CorePackages = game:GetService("CorePackages")
local RoduxModule = require(CorePackages.Packages.Rodux)
local CryoModule = require(CorePackages.Packages.Cryo)
local Actions = script.Parent.Parent.Actions

return (RoduxModule.createReducer({}, {
	[require(Actions.AddPlayer).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { [p2.userId] = {} })
	end,
	[require(Actions.RemovePlayer).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { [p2.userId] = CryoModule.None })
	end,
	[require(Actions.SetPlayerLeaderstat).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		if p1[p2.userId] == nil then
			return p1
		else
			return CryoModule.Dictionary.join(p1, {
				[p2.userId] = CryoModule.Dictionary.join(p1[p2.userId], { [p2.leaderstat] = p2.value })
			})
		end
	end
}))