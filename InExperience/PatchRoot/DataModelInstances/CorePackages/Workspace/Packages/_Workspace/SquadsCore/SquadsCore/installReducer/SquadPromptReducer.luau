-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local SetSquadPromptModule = require(SquadsCore.Actions.SetSquadPrompt)
local CloseSquadPromptModule = require(SquadsCore.Actions.CloseSquadPrompt)
local CryoModule = require(Parent.Cryo)

return require(Parent.Rodux).createReducer({ arguments = {} }, {
	[SetSquadPromptModule.name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { arguments = p2.arguments or {} })
	end,
	[CloseSquadPromptModule.name] = function(_, _)
		return { arguments = {} }
	end
})