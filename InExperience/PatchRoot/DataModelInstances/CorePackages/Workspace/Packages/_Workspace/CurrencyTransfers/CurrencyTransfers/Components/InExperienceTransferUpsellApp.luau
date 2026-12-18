local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local ReactModule = require(CurrencyTransfers.Parent.React)
local FFlagEnableRobuxTransferSubscriptionUpsellV2ListenerModule = require(CurrencyTransfers.Flags.FFlagEnableRobuxTransferSubscriptionUpsellV2Listener)
local InExperienceRobuxTransferSubscriptionUpsellModule = require(CurrencyTransfers.Components.InExperienceRobuxTransferSubscriptionUpsell)
local UseRobuxTransferSubscriptionUpsellListenerEffectModule = require(CurrencyTransfers.Hooks.useRobuxTransferSubscriptionUpsellListenerEffect)
local TransferVisualProvidersModule = require(CurrencyTransfers.Components.TransferVisualProviders)
local FFlagCurrencyTransferDeferVisualProvidersModule = require(CurrencyTransfers.Flags.FFlagCurrencyTransferDeferVisualProviders)

return function()
	-- upvalues: ReactModule (copy), FFlagEnableRobuxTransferSubscriptionUpsellV2ListenerModule (copy), UseRobuxTransferSubscriptionUpsellListenerEffectModule (copy), InExperienceRobuxTransferSubscriptionUpsellModule (copy), FFlagCurrencyTransferDeferVisualProvidersModule (copy), TransferVisualProvidersModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(nil)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy), FFlagEnableRobuxTransferSubscriptionUpsellV2ListenerModule (upval), UseStateResult2_1 (copy)
		UseStateResult2(false)
		
		if FFlagEnableRobuxTransferSubscriptionUpsellV2ListenerModule then
			UseStateResult2_1(nil)
		end
	end, {})
	UseRobuxTransferSubscriptionUpsellListenerEffectModule((ReactModule.useCallback(function(p1)
		-- upvalues: FFlagEnableRobuxTransferSubscriptionUpsellV2ListenerModule (upval), UseStateResult2_1 (copy), UseStateResult2 (copy)
		if FFlagEnableRobuxTransferSubscriptionUpsellV2ListenerModule then
			UseStateResult2_1(p1)
		end
		UseStateResult2(true)
	end, {})))
	
	if UseStateResult then
		local ScreenGui = ReactModule.createElement("ScreenGui", {
			DisplayOrder = 8,
			ScreenInsets = Enum.ScreenInsets.None,
			ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		}, {
			SubscriptionUpsell = ReactModule.createElement(InExperienceRobuxTransferSubscriptionUpsellModule, {
				onClose = UseResult,
				failureReason = if FFlagEnableRobuxTransferSubscriptionUpsellV2ListenerModule then UseStateResult1 else nil
			})
		})
		
		return if FFlagCurrencyTransferDeferVisualProvidersModule then ReactModule.createElement(TransferVisualProvidersModule, nil, { UpsellScreen = ScreenGui }) else ScreenGui
	else
		return nil
	end
end