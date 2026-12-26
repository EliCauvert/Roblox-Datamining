-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Rodux = require(PurchasePrompt.Parent.PurchasePromptDeps).Rodux
local SetPurchaseCallbacksModule = require(PurchasePrompt.Actions.SetPurchaseCallbacks)
local FFlagAddOnRobloxSubscriptionUpsellSuccessCallbackToUnifiedPurchaseModal = require(PurchasePrompt.Parent.SharedFlags).FFlagAddOnRobloxSubscriptionUpsellSuccessCallbackToUnifiedPurchaseModal

return (Rodux.createReducer({}, {
	[SetPurchaseCallbacksModule.name] = function(_, p1)
		-- upvalues: FFlagAddOnRobloxSubscriptionUpsellSuccessCallbackToUnifiedPurchaseModal (copy)
		return {
			onFlowComplete = p1.purchaseCallbacks.onFlowComplete,
			onPurchaseSuccess = p1.purchaseCallbacks.onPurchaseSuccess,
			onBuyItemButtonMounted = p1.purchaseCallbacks.onBuyItemButtonMounted,
			onPurchaseAttempt = p1.purchaseCallbacks.onPurchaseAttempt,
			onRobloxSubscriptionUpsellSuccess = if FFlagAddOnRobloxSubscriptionUpsellSuccessCallbackToUnifiedPurchaseModal then p1.purchaseCallbacks.onRobloxSubscriptionUpsellSuccess else nil,
			fetchProductInfo = p1.purchaseCallbacks.fetchProductInfo,
			onLaunchAfterPurchase = p1.purchaseCallbacks.onLaunchAfterPurchase
		}
	end
}))