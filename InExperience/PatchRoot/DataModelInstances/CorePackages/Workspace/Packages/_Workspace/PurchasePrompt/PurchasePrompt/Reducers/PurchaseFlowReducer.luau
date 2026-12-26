-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Rodux = require(PurchasePrompt.Parent.PurchasePromptDeps).Rodux
local SetPurchaseFlowModule = require(PurchasePrompt.Actions.SetPurchaseFlow)
local CompleteRequestModule = require(PurchasePrompt.Actions.CompleteRequest)
local PurchaseFlowModule = require(PurchasePrompt.Enums.PurchaseFlow)

return Rodux.createReducer(false, {
	[CompleteRequestModule.name] = function(_, _)
		-- upvalues: PurchaseFlowModule (copy)
		return PurchaseFlowModule.None
	end,
	[SetPurchaseFlowModule.name] = function(_, p1)
		return p1.purchaseFlow
	end
})