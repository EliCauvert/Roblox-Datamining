-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script.Parent
local RoduxModule = require(Parent.Parent.Rodux)
local InvitesModule = require(Parent.Reducers.Invites)

return function(p1)
	-- upvalues: RoduxModule (copy), InvitesModule (copy)
	return RoduxModule.combineReducers({ Invites = InvitesModule(p1) })
end