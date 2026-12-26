-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local MakeActionCreatorFunction = require(PurchasePrompt.Parent.Rodux).makeActionCreator
local _ = require(PurchasePrompt.Models.RobuxUpsell)
local ActionCreator = MakeActionCreatorFunction(script.Name, function(Products, Selection, VirtualItemBadgeType, ExperimentVariant)
	return {
		products = Products,
		selection = Selection,
		virtualItemBadgeType = VirtualItemBadgeType,
		experimentVariant = ExperimentVariant
	}
end)
local Module = {
	name = ActionCreator.name,
	__call = function(_, p1, p2, p3, p4)
		-- upvalues: ActionCreator (copy)
		return ActionCreator(p1, p2, p3, p4)
	end
}
setmetatable(Module, Module)

return Module