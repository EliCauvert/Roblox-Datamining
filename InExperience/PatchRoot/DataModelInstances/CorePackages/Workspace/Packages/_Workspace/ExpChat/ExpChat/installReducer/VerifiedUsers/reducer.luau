-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("ExpChat").Parent
local RoduxModule = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary
local Actions = require(Parent.ExpChatShared).Actions

return RoduxModule.createReducer({}, {
	[Actions.PlayerAdded.name] = function(p1, p2)
		-- upvalues: Dictionary (copy)
		if p2.hasVerifiedBadge then
			return Dictionary.join(p1, { [p2.userId] = p2.hasVerifiedBadge })
		else
			return p1
		end
	end,
	[Actions.PlayerRemoved.name] = function(p1, p2)
		-- upvalues: Dictionary (copy)
		if p1[p2.userId] == nil then
			return p1
		else
			return Dictionary.removeKey(p1, p2.userId)
		end
	end
})