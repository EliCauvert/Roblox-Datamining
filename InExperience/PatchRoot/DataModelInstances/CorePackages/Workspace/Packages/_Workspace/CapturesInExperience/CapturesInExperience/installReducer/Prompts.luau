-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local CryoModule = require(Parent1.Cryo)
local RoduxModule = require(Parent1.Rodux)
local PromptDismissedModule = require(Parent.Actions.PromptDismissed)
local PromptTriggeredModule = require(Parent.Actions.PromptTriggered)
local _ = require(Parent.Types)

return RoduxModule.createReducer({}, {
	[PromptDismissedModule.name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.List.filter(p1, function(p3): boolean
			-- upvalues: p2 (copy)
			return p3.PromptId ~= p2.promptId
		end)
	end,
	[PromptTriggeredModule.name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.List.join(p1, {
			{
				PromptData = p2.promptData,
				PromptType = p2.promptType,
				PromptId = p2.promptId
			}
		})
	end
})