-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local RoduxModule = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary

return RoduxModule.createReducer({ timeoutData = { endTimestamp = 0, isEnforced = false } }, {
	[require(ExpChat.Actions.ChatTimeoutUpdated).name] = function(p1, p2)
		-- upvalues: Dictionary (copy)
		return Dictionary.join(p1, {
			timeoutData = {
				endTimestamp = p2.endTimestamp,
				isEnforced = p2.isEnforced
			}
		})
	end
})