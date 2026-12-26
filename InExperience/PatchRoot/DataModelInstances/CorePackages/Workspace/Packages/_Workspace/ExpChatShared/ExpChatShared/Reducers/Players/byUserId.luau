-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ExpChatShared = script:FindFirstAncestor("ExpChatShared")
local Parent = ExpChatShared.Parent
local RoduxModule = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary
local Actions = ExpChatShared.Actions

return RoduxModule.createReducer({}, {
	[require(Actions.PlayerAdded).name] = function(p1, p2)
		-- upvalues: Dictionary (copy)
		return Dictionary.join(p1, {
			[p2.userId] = {
				userId = p2.userId,
				username = p2.username,
				displayName = p2.displayName
			}
		})
	end,
	[require(Actions.PlayerRemoved).name] = function(p1, p2)
		-- upvalues: Dictionary (copy)
		return Dictionary.removeKey(p1, p2.userId)
	end
})