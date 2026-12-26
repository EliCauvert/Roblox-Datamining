-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local CryoModule = require(Parent1.Cryo)

return require(Parent1.Rodux).createReducer({ byUniverseId = {} }, {
	[require(Parent.Actions.MomentsEligibilityReceived).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return {
			byUniverseId = CryoModule.Dictionary.join(p1.byUniverseId, { [p2.universeId] = p2.isEligible })
		}
	end
})