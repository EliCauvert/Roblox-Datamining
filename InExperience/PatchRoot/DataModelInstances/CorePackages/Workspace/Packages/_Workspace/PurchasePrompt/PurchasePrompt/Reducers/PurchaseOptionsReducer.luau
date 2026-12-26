-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Rodux = require(PurchasePrompt.Parent.PurchasePromptDeps).Rodux
local SetPurchaseOptionsModule = require(PurchasePrompt.Actions.SetPurchaseOptions)
local _ = require(PurchasePrompt.types)

return (Rodux.createReducer({
	shouldSkipOwnershipCheck = false,
	shouldFetchCartPricing = false
}, {
	[SetPurchaseOptionsModule.name] = function(_, p1)
		return p1.purchaseOptions
	end
}))