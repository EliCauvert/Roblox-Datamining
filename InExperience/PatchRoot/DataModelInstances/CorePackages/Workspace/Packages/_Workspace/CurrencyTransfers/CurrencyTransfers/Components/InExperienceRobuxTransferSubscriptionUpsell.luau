local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local ReactModule = require(Parent.React)
local FailureReasonModule = require(CurrencyTransfers.Enums.FailureReason)
local FFlagEnableRobuxTransferSubscriptionUpsellV2ListenerModule = require(CurrencyTransfers.Flags.FFlagEnableRobuxTransferSubscriptionUpsellV2Listener)
local TransferLocalizationKeysModule = require(CurrencyTransfers.Localization.TransferLocalizationKeys)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local AmpWizardTransferConstantsModule = require(CurrencyTransfers.Constants.AmpWizardTransferConstants)
local InExpAmpWizardController = require(Parent.AmpUpsell).InExpAmpWizardController
local RobloxSubscriptionPurchaseAppModule = require(Parent.RobloxSubscriptionPurchaseApp)
local SurfaceName = RobloxSubscriptionPurchaseAppModule.SurfaceName
local SurfaceContext = RobloxSubscriptionPurchaseAppModule.SurfaceContext

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), TransferLocalizationKeysModule (copy), FFlagEnableRobuxTransferSubscriptionUpsellV2ListenerModule (copy), FailureReasonModule (copy), ReactModule (copy), SurfaceName (copy), SurfaceContext (copy), InExpAmpWizardController (copy), AmpWizardTransferConstantsModule (copy)
	local UseLocalizationResult = UseLocalizationFunction(TransferLocalizationKeysModule.Presets.SubscriptionUpsellContainer)
	local OnCloseFunction = p1.onClose
	local FreeTransfersExhaustedTitle = (if FFlagEnableRobuxTransferSubscriptionUpsellV2ListenerModule and p1.failureReason == FailureReasonModule.NoFreeTransfersRemaining then UseLocalizationResult.FreeTransfersExhaustedTitle else UseLocalizationResult.UpsellSubscriptionTitle) or ""
	ReactModule.useEffect(function()
		-- upvalues: FreeTransfersExhaustedTitle (ref), SurfaceName (upval), SurfaceContext (upval), InExpAmpWizardController (upval), OnCloseFunction (copy), AmpWizardTransferConstantsModule (upval)
		InExpAmpWizardController.OpenAmpWizardContainerInExp("CanInitiateRobuxTransfer", function()
			-- upvalues: OnCloseFunction (upval)
			OnCloseFunction()
		end, {
			purchaseUIOptions = { title = FreeTransfersExhaustedTitle },
			surfaceName = SurfaceName.RobuxTransferUpsell,
			surfaceContext = SurfaceContext.InGame
		}, AmpWizardTransferConstantsModule.ENTRY_POINT_EVENT_CTX, nil, AmpWizardTransferConstantsModule.NAMESPACE_NAME)
	end, {})
	
	return ReactModule.createElement(ReactModule.Fragment, {})
end