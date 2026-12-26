-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local CompleteRobloxSubscriptionUpsellFlowModule = require(RobloxSubscriptionPurchaseApp.Actions.completeRobloxSubscriptionUpsellFlow)
local UseNativePurchaseFinishedListenerModule = require(RobloxSubscriptionPurchaseApp.Hooks.useNativePurchaseFinishedListener)
local FFlagEnableHeadlessSubscriptionNativePurchaseCancelCallbackModule = require(RobloxSubscriptionPurchaseApp.Flags.FFlagEnableHeadlessSubscriptionNativePurchaseCancelCallback)
local UseRobloxSubscriptionChangedListenerModule = require(RobloxSubscriptionPurchaseApp.Hooks.useRobloxSubscriptionChangedListener)
local UseSubscriptionPollingTimeoutGuardModule = require(RobloxSubscriptionPurchaseApp.Hooks.useSubscriptionPollingTimeoutGuard)
local UseMembershipConfigChangePollerModule = require(RobloxSubscriptionPurchaseApp.Hooks.useMembershipConfigChangePoller)
local FFlagPlusMembershipConfigChangeCheck = require(Parent.SharedFlags).FFlagPlusMembershipConfigChangeCheck
local UseHeadlessSubscriptionErrorCompletionModule = require(RobloxSubscriptionPurchaseApp.Hooks.useHeadlessSubscriptionErrorCompletion)

return function()
	-- upvalues: FFlagEnableHeadlessSubscriptionNativePurchaseCancelCallbackModule (copy), UseNativePurchaseFinishedListenerModule (copy), CompleteRobloxSubscriptionUpsellFlowModule (copy), UseRobloxSubscriptionChangedListenerModule (copy), UseSubscriptionPollingTimeoutGuardModule (copy), FFlagPlusMembershipConfigChangeCheck (copy), UseMembershipConfigChangePollerModule (copy), UseHeadlessSubscriptionErrorCompletionModule (copy)
	if FFlagEnableHeadlessSubscriptionNativePurchaseCancelCallbackModule then
		UseNativePurchaseFinishedListenerModule(nil, nil, function()
			-- upvalues: CompleteRobloxSubscriptionUpsellFlowModule (upval)
			CompleteRobloxSubscriptionUpsellFlowModule()
		end)
	else
		UseNativePurchaseFinishedListenerModule()
	end
	UseRobloxSubscriptionChangedListenerModule()
	UseSubscriptionPollingTimeoutGuardModule()
	
	if FFlagPlusMembershipConfigChangeCheck then
		UseMembershipConfigChangePollerModule()
	end
	UseHeadlessSubscriptionErrorCompletionModule()
	
	return nil
end