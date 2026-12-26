-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Rodux = require(Parent.PurchasePromptDeps).Rodux
local SetProductPayloadModule = require(PurchasePrompt.Actions.SetProductPayload)
local CompleteRequestModule = require(PurchasePrompt.Actions.CompleteRequest)
local FFlagEnableUnifiedPurchaseFlowForDevSubs = require(Parent.SharedFlags).FFlagEnableUnifiedPurchaseFlowForDevSubs
local FFlagPromptPurchaseClearStateOnCompletionModule = require(PurchasePrompt.Flags.FFlagPromptPurchaseClearStateOnCompletion)
local T = {}

return (Rodux.createReducer(T, {
	[SetProductPayloadModule.name] = function(_, p1)
		return p1.productPayload
	end,
	[CompleteRequestModule.name] = function(p1, _)
		-- upvalues: FFlagEnableUnifiedPurchaseFlowForDevSubs (copy), T (copy), FFlagPromptPurchaseClearStateOnCompletionModule (copy)
		return if FFlagEnableUnifiedPurchaseFlowForDevSubs and p1.kind == "DeveloperSubscription" then T elseif FFlagPromptPurchaseClearStateOnCompletionModule then T else p1
	end
}))