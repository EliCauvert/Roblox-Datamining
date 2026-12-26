-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Rodux = require(PurchasePrompt.Parent.PurchasePromptDeps).Rodux
local SetPurchaseAnalyticsMetadataModule = require(PurchasePrompt.Actions.SetPurchaseAnalyticsMetadata)
local CompleteRequestModule = require(PurchasePrompt.Actions.CompleteRequest)
local T = {}

return (Rodux.createReducer(T, {
	[SetPurchaseAnalyticsMetadataModule.name] = function(_, p1)
		return {
			purchaseFlowUUID = p1.purchaseAnalyticsMetadata.purchaseFlowUUID,
			surface = p1.purchaseAnalyticsMetadata.surface,
			productId = p1.purchaseAnalyticsMetadata.productId,
			productType = p1.purchaseAnalyticsMetadata.productType,
			productTargetId = p1.purchaseAnalyticsMetadata.productTargetId,
			saleLocationUniverseId = p1.purchaseAnalyticsMetadata.saleLocationUniverseId,
			productUniverseId = p1.purchaseAnalyticsMetadata.productUniverseId,
			price = p1.purchaseAnalyticsMetadata.price,
			userRobuxBalance = p1.purchaseAnalyticsMetadata.userRobuxBalance,
			eventMetadata = p1.purchaseAnalyticsMetadata.eventMetadata
		}
	end,
	[CompleteRequestModule.name] = function(_, _)
		-- upvalues: T (copy)
		return T
	end
}))