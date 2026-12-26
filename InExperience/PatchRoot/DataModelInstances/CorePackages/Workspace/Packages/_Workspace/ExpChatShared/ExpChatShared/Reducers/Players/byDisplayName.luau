-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ExpChatShared = script:FindFirstAncestor("ExpChatShared")
local Parent = ExpChatShared.Parent
local RoduxModule = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary
local List = require(Parent.llama).List
local Actions = ExpChatShared.Actions

return RoduxModule.createReducer({}, {
	[require(Actions.PlayerAdded).name] = function(p1, p2)
		-- upvalues: Dictionary (copy), List (copy)
		local Lowered = string.lower(p2.displayName)
		
		return Dictionary.join(p1, { [Lowered] = List.append(p1[Lowered] or {}, p2.userId) })
	end,
	[require(Actions.PlayerRemoved).name] = function(p1, p2)
		-- upvalues: Dictionary (copy), List (copy)
		return Dictionary.map(p1, function(p3)
			-- upvalues: List (upval), p2 (copy)
			return List.removeValue(p3, p2.userId)
		end)
	end
})