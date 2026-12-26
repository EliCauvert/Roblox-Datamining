-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local MarketplaceService = game:GetService("MarketplaceService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local RobloxSubscriptionStoreModule = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)
local GetSubscriptionPurchaseUrlModule = require(RobloxSubscriptionPurchaseApp.Utils.getSubscriptionPurchaseUrl)
local WebViewServiceWrapperModule = require(RobloxSubscriptionPurchaseApp.Utils.WebViewServiceWrapper)
local PromptStateModule = require(RobloxSubscriptionPurchaseApp.Enums.PromptState)
local ConstantsModule = require(RobloxSubscriptionPurchaseApp.Constants)
local _ = require(RobloxSubscriptionPurchaseApp.Models.GetRobloxSubscriptionProductsModel)
local CompleteRobloxSubscriptionUpsellFlowModule = require(RobloxSubscriptionPurchaseApp.Actions.completeRobloxSubscriptionUpsellFlow)
local TransitionToErrorModule = require(RobloxSubscriptionPurchaseApp.Actions.transitionToError)
local ErrorReasonModule = require(RobloxSubscriptionPurchaseApp.Enums.ErrorReason)
local ClaimEventSubscriptionModule = require(RobloxSubscriptionPurchaseApp.Network.claimEventSubscription)
local RobloxPlusSheetKindModule = require(RobloxSubscriptionPurchaseApp.Enums.RobloxPlusSheetKind)
local RobloxSubscriptionUpsellTelemetryModule = require(RobloxSubscriptionPurchaseApp.Events.RobloxSubscriptionUpsellTelemetry)
local LogRobloxSubscriptionUpsellCounterModule = require(RobloxSubscriptionPurchaseApp.Utils.logRobloxSubscriptionUpsellCounter)
local LogSubscriptionPurchaseFlowEventModule = require(RobloxSubscriptionPurchaseApp.Utils.logSubscriptionPurchaseFlowEvent)
local FFlagTTOnboardingSheetModule = require(RobloxSubscriptionPurchaseApp.Flags.FFlagTTOnboardingSheet)
local FFlagEnableSubscriptionPurchaseFlowEventIngestModule = require(RobloxSubscriptionPurchaseApp.Flags.FFlagEnableSubscriptionPurchaseFlowEventIngest)
local FFlagEnableStudioMockPurchaseRobloxSubscriptionModule = require(RobloxSubscriptionPurchaseApp.Flags.FFlagEnableStudioMockPurchaseRobloxSubscription)
local FFlagEnablePlusReferralLandingSheet = require(RobloxSubscriptionPurchaseApp.Parent.SharedFlags).FFlagEnablePlusReferralLandingSheet
local FStringBlackbirdWebviewHeaderName = game:DefineFastString("FStringBlackbirdWebviewHeaderName", "Black bird")
local EnableSubscriptionPurchaseReferrerIdEngineFeature = game:GetEngineFeature("EnableSubscriptionPurchaseReferrerId")

local function getPaymentProviderForPlatform(Platform): string --[[ Line: 39 | Recovered 1 call inlined by the compiler ]]
	return if Platform == Enum.Platform.IOS then "AppleAppStore" elseif Platform == Enum.Platform.Android then "GooglePlayStore" else "Unknown"
end

function performRobloxSubscriptionPurchase()
	-- upvalues: RobloxSubscriptionStoreModule (copy), FFlagEnableStudioMockPurchaseRobloxSubscriptionModule (copy), RunService (copy), MarketplaceService (copy), CompleteRobloxSubscriptionUpsellFlowModule (copy), FFlagEnableSubscriptionPurchaseFlowEventIngestModule (copy), LogSubscriptionPurchaseFlowEventModule (copy), FFlagTTOnboardingSheetModule (copy), RobloxPlusSheetKindModule (copy), PromptStateModule (copy), ClaimEventSubscriptionModule (copy), TransitionToErrorModule (copy), ErrorReasonModule (copy), LogRobloxSubscriptionUpsellCounterModule (copy), RobloxSubscriptionUpsellTelemetryModule (copy), UserInputService (copy), FFlagEnablePlusReferralLandingSheet (copy), WebViewServiceWrapperModule (copy), GetSubscriptionPurchaseUrlModule (copy), FStringBlackbirdWebviewHeaderName (copy), EnableSubscriptionPurchaseReferrerIdEngineFeature (copy), ConstantsModule (copy), getPaymentProviderForPlatform (copy)
	local GetResult = RobloxSubscriptionStoreModule.get()
	local RobloxSubscriptionProductId = GetResult.getRobloxSubscriptionProductId()
	local PaymentSessionId = GetResult.getPaymentSessionId()
	
	if RobloxSubscriptionProductId == nil then return end
	if FFlagEnableStudioMockPurchaseRobloxSubscriptionModule and RunService:IsStudio() then
		MarketplaceService:SignalMockPurchaseRobloxSubscription()
		GetResult.setDidTryPurchasing(true)
		CompleteRobloxSubscriptionUpsellFlowModule()
		
		return
	end
	if FFlagEnableSubscriptionPurchaseFlowEventIngestModule then
		LogSubscriptionPurchaseFlowEventModule("SubscriptionPurchaseAttempted")
	end
	if FFlagTTOnboardingSheetModule and GetResult.getPurchaseUIOptions().sheetKind == RobloxPlusSheetKindModule.TT then
		GetResult.setIsNativePurchase(false)
		GetResult.setPromptState(PromptStateModule.SubscriptionPurchaseInProgress)
		ClaimEventSubscriptionModule():andThen(function()
			-- upvalues: GetResult (copy), CompleteRobloxSubscriptionUpsellFlowModule (upval)
			GetResult.setDidTryPurchasing(true)
			CompleteRobloxSubscriptionUpsellFlowModule()
		end, function()
			-- upvalues: TransitionToErrorModule (upval), ErrorReasonModule (upval), LogRobloxSubscriptionUpsellCounterModule (upval), RobloxSubscriptionUpsellTelemetryModule (upval)
			TransitionToErrorModule(ErrorReasonModule.GenericError, "performRobloxSubscriptionPurchase")
			LogRobloxSubscriptionUpsellCounterModule(RobloxSubscriptionUpsellTelemetryModule.RobloxSubscriptionUpsellPurchaseFailedCounter)
		end)
		
		return
	end
	local Platform = UserInputService:GetPlatform()
	local ReferrerId = if FFlagEnablePlusReferralLandingSheet then GetResult.getReferrerId() else nil
	
	if Platform == Enum.Platform.Windows or (Platform == Enum.Platform.OSX or Platform == Enum.Platform.Linux) then
		GetResult.setIsNativePurchase(false)
		GetResult.setPromptState(PromptStateModule.SubscriptionPurchaseUIReady)
		WebViewServiceWrapperModule.new({
			url = GetSubscriptionPurchaseUrlModule(RobloxSubscriptionProductId, PaymentSessionId, ReferrerId),
			title = FStringBlackbirdWebviewHeaderName,
			closeCallback = function()
				-- upvalues: GetResult (copy), CompleteRobloxSubscriptionUpsellFlowModule (upval)
				GetResult.setDidTryPurchasing(true)
				CompleteRobloxSubscriptionUpsellFlowModule()
			end,
			onOpenCallback = function()
				-- upvalues: GetResult (copy), PromptStateModule (upval)
				GetResult.setPromptState(PromptStateModule.SubscriptionPurchaseInProgress)
			end
		}):open()
		
		return
	end
	GetResult.setPromptState(PromptStateModule.SubscriptionPurchaseInProgress)
	local PaymentProviderForPlatform: string = getPaymentProviderForPlatform(Platform)
	GetResult.setIsNativePurchase(true)
	local Success, _ = pcall(function()
		-- upvalues: FFlagEnablePlusReferralLandingSheet (upval), EnableSubscriptionPurchaseReferrerIdEngineFeature (upval), ReferrerId (copy), MarketplaceService (upval), ConstantsModule (upval), RobloxSubscriptionProductId (copy), PaymentProviderForPlatform (copy), PaymentSessionId (copy)
		if FFlagEnablePlusReferralLandingSheet and EnableSubscriptionPurchaseReferrerIdEngineFeature and ReferrerId then
			MarketplaceService:PerformSubscriptionPurchaseV3Async(ConstantsModule.ROBLOX_SUBSCRIPTION_PRODUCT_TYPE, RobloxSubscriptionProductId, PaymentProviderForPlatform, PaymentSessionId, ReferrerId)
		else
			MarketplaceService:PerformSubscriptionPurchaseV3Async(ConstantsModule.ROBLOX_SUBSCRIPTION_PRODUCT_TYPE, RobloxSubscriptionProductId, PaymentProviderForPlatform, PaymentSessionId)
		end
	end)
	
	if not Success then
		TransitionToErrorModule(ErrorReasonModule.GenericError, "performRobloxSubscriptionPurchase")
		LogRobloxSubscriptionUpsellCounterModule(RobloxSubscriptionUpsellTelemetryModule.RobloxSubscriptionUpsellPurchaseFailedCounter)
	end
end

return performRobloxSubscriptionPurchase