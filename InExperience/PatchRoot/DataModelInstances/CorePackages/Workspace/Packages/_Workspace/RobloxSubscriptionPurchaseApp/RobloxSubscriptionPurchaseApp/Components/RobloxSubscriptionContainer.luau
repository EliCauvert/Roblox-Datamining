-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local PromptStateModule = require(RobloxSubscriptionPurchaseApp.Enums.PromptState)
local RobloxSubscriptionStoreModule = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)
local CompleteRobloxSubscriptionUpsellFlowModule = require(RobloxSubscriptionPurchaseApp.Actions.completeRobloxSubscriptionUpsellFlow)
local SignalsReactModule = require(Parent.SignalsReact)
local UseNativePurchaseFinishedListenerModule = require(RobloxSubscriptionPurchaseApp.Hooks.useNativePurchaseFinishedListener)
local UseRobloxSubscriptionChangedListenerModule = require(RobloxSubscriptionPurchaseApp.Hooks.useRobloxSubscriptionChangedListener)
local UseSubscriptionPollingTimeoutGuardModule = require(RobloxSubscriptionPurchaseApp.Hooks.useSubscriptionPollingTimeoutGuard)
local UseMembershipConfigChangePollerModule = require(RobloxSubscriptionPurchaseApp.Hooks.useMembershipConfigChangePoller)
local FFlagPlusMembershipConfigChangeCheck = require(Parent.SharedFlags).FFlagPlusMembershipConfigChangeCheck
local FFlagOnboardingSheetLayout = require(Parent.SharedFlags).FFlagOnboardingSheetLayout
local FFlagRobloxPlusSheetLayoutOptionsModule = require(RobloxSubscriptionPurchaseApp.Flags.FFlagRobloxPlusSheetLayoutOptions)
local Sheet = FoundationModule.Sheet
local DialogSize = FoundationModule.Enums.DialogSize
local BlackbirdSheetContentModule = require(script.Parent.BlackbirdSheetContent)
local ErrorSheetContentModule = require(script.Parent.ErrorSheetContent)
local Map = { [PromptStateModule.Error] = true }
local Set = {
	[PromptStateModule.SubscriptionPurchaseUIReady] = true,
	[PromptStateModule.SubscriptionPurchaseInProgress] = true,
	[PromptStateModule.SubscriptionStatusPolling] = true,
	[PromptStateModule.Error] = true
}

return function()
	-- upvalues: RobloxSubscriptionStoreModule (copy), SignalsReactModule (copy), UseNativePurchaseFinishedListenerModule (copy), UseRobloxSubscriptionChangedListenerModule (copy), UseSubscriptionPollingTimeoutGuardModule (copy), FFlagPlusMembershipConfigChangeCheck (copy), UseMembershipConfigChangePollerModule (copy), FFlagRobloxPlusSheetLayoutOptionsModule (copy), BlackbirdSheetContentModule (copy), ErrorSheetContentModule (copy), Map (copy), Set (copy), ReactModule (copy), Sheet (copy), CompleteRobloxSubscriptionUpsellFlowModule (copy), DialogSize (copy), FFlagOnboardingSheetLayout (copy)
	local GetResult = RobloxSubscriptionStoreModule.get()
	local UseSignalStateResult = SignalsReactModule.useSignalState(GetResult.getPromptState)
	UseNativePurchaseFinishedListenerModule()
	UseRobloxSubscriptionChangedListenerModule()
	UseSubscriptionPollingTimeoutGuardModule()
	
	if FFlagPlusMembershipConfigChangeCheck then
		UseMembershipConfigChangePollerModule()
	end
	local UseSignalStateResult1 = if FFlagRobloxPlusSheetLayoutOptionsModule then SignalsReactModule.useSignalState(GetResult.getPurchaseUIOptions) else nil
	local BlackbirdSheetContentModuleResult = BlackbirdSheetContentModule()
	local ErrorSheetContentModuleResult = ErrorSheetContentModule()
	local ErrorSheetContentModuleResult1 = if Map[UseSignalStateResult] == true then ErrorSheetContentModuleResult else BlackbirdSheetContentModuleResult
	
	return Set[UseSignalStateResult] == true and ReactModule.createElement(Sheet.Root, {
		preferCenterSheet = true,
		onClose = function()
			-- upvalues: CompleteRobloxSubscriptionUpsellFlowModule (upval)
			CompleteRobloxSubscriptionUpsellFlowModule()
		end,
		size = if FFlagRobloxPlusSheetLayoutOptionsModule and UseSignalStateResult1 and UseSignalStateResult1.sheetSize and not Map[UseSignalStateResult] then UseSignalStateResult1.sheetSize else DialogSize.Medium
	}, {
		Header = ErrorSheetContentModuleResult1.Header,
		FullBleed = if FFlagOnboardingSheetLayout then ErrorSheetContentModuleResult1.FullBleed else nil,
		Content = ErrorSheetContentModuleResult1.Content,
		Actions = ErrorSheetContentModuleResult1.Actions
	}) or nil
end