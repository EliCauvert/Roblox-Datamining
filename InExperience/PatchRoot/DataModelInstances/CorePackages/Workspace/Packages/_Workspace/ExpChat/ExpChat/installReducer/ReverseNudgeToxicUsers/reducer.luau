-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local RoduxModule = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary
local Actions = ExpChat.Actions

return RoduxModule.createReducer({}, {
	[require(Actions.AddReverseNudgeToxicUser).name] = function(p1, p2)
		-- upvalues: Dictionary (copy)
		return Dictionary.join(p1, { [p2.toxicUserId] = p2.reverseNudgeType })
	end,
	[require(Actions.RemoveReverseNudgeToxicUser).name] = function(p1, p2)
		-- upvalues: Dictionary (copy)
		return Dictionary.removeKey(p1, p2.toxicUserId)
	end
})