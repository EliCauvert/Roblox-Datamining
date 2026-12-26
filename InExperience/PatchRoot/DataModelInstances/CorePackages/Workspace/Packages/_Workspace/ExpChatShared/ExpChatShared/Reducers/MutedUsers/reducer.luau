-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ExpChatShared = script:FindFirstAncestor("ExpChatShared")
local Parent = ExpChatShared.Parent
local RoduxModule = require(Parent.Rodux)
local Set = require(Parent.llama).Set
local Actions = ExpChatShared.Actions

return RoduxModule.createReducer({}, {
	[require(Actions.UserMuted).name] = function(p1, p2)
		-- upvalues: Set (copy)
		return Set.add(p1, p2.userId)
	end,
	[require(Actions.UserUnmuted).name] = function(p1, p2)
		-- upvalues: Set (copy)
		return Set.subtract(p1, p2.userId)
	end
})