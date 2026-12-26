-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local CorePackages = game:GetService("CorePackages")
local RoduxModule = require(CorePackages.Packages.Rodux)
local CryoModule = require(CorePackages.Packages.Cryo)
local Parent = script.Parent.Parent
local PromptTypeModule = require(Parent.PromptType)

return (RoduxModule.createReducer({
	promptType = nil,
	humanoidDescription = nil,
	rigType = nil,
	itemId = nil,
	itemType = nil,
	itemName = nil,
	isFavorited = nil,
	queue = {},
	infoQueue = {}
}, {
	[require(Parent.Actions.CloseOpenPrompt).name] = function(p1, _)
		-- upvalues: CryoModule (copy)
		if CryoModule.isEmpty(p1.queue) then
			return { queue = p1.queue, infoQueue = p1.infoQueue }
		else
			return CryoModule.Dictionary.join(p1.infoQueue[1], {
				promptType = p1.queue[1],
				queue = CryoModule.List.removeIndex(p1.queue, 1),
				infoQueue = CryoModule.List.removeIndex(p1.infoQueue, 1)
			})
		end
	end,
	[require(Parent.Actions.OpenPrompt).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		if p1.promptType == nil then
			return CryoModule.Dictionary.join(p1, { promptType = p2.promptType }, p2.promptInfo)
		else
			return CryoModule.Dictionary.join(p1, {
				queue = CryoModule.List.join(p1.queue, { p2.promptType }),
				infoQueue = CryoModule.List.join(p1.infoQueue, { p2.promptInfo })
			})
		end
	end,
	[require(Parent.Actions.CreateOutfitConfirmed).name] = function(p1, _)
		-- upvalues: CryoModule (copy), PromptTypeModule (copy)
		return CryoModule.Dictionary.join(p1, { promptType = PromptTypeModule.EnterOutfitName })
	end
}))