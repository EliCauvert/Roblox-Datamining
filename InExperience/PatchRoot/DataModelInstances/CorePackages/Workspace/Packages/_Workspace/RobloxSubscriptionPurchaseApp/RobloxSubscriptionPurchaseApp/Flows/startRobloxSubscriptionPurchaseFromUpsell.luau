-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local RobloxSubscriptionStoreModule = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)
local _ = require(RobloxSubscriptionPurchaseApp.Models.GetRobloxSubscriptionProductsModel)
local PromptStateModule = require(RobloxSubscriptionPurchaseApp.Enums.PromptState)
local _ = require(RobloxSubscriptionPurchaseApp.types)
local CreatePaymentSessionModule = require(RobloxSubscriptionPurchaseApp.Network.createPaymentSession)
local PerformRobloxSubscriptionPurchaseModule = require(RobloxSubscriptionPurchaseApp.Actions.performRobloxSubscriptionPurchase)
local RobloxSubscriptionHeadlessOverlayControllerModule = require(RobloxSubscriptionPurchaseApp.Flows.RobloxSubscriptionHeadlessOverlayController)
local TransitionToErrorModule = require(RobloxSubscriptionPurchaseApp.Actions.transitionToError)
local ErrorReasonModule = require(RobloxSubscriptionPurchaseApp.Enums.ErrorReason)
local LogRobloxSubscriptionUpsellCounterModule = require(RobloxSubscriptionPurchaseApp.Utils.logRobloxSubscriptionUpsellCounter)
local RobloxSubscriptionUpsellTelemetryModule = require(RobloxSubscriptionPurchaseApp.Events.RobloxSubscriptionUpsellTelemetry)
local LogSubscriptionPurchaseFlowEventModule = require(RobloxSubscriptionPurchaseApp.Utils.logSubscriptionPurchaseFlowEvent)
local FFlagEnableSubscriptionPurchaseFlowEventIngestModule = require(RobloxSubscriptionPurchaseApp.Flags.FFlagEnableSubscriptionPurchaseFlowEventIngest)
local UniversalAppPolicyModule = require(Parent.UniversalAppPolicy)
local FFlagEnableBuyRobuxSdui = require(Parent.SharedFlags).FFlagEnableBuyRobuxSdui
local GetAppFeaturePoliciesFunction = UniversalAppPolicyModule.getAppFeaturePolicies
local _ = require(RobloxSubscriptionPurchaseApp.Enums.RobloxSubscriptionFlowCompleteReason)
local ConstantsModule = require(RobloxSubscriptionPurchaseApp.Constants)

local function createProductFromParams(p1)
	-- upvalues: ConstantsModule (copy)
	return {
		PeriodType = "",
		EligibleOffers = if p1.isFreeTrial then {
			{ Duration = 0, OfferType = "FreeTrial", PeriodType = "" }
		} else {},
		LocalizedPrice = { CurrencyCode = "", Nanos = 0, Units = 0 },
		LocalizedPriceDisplayString = p1.displayPrice,
		ProductKey = {
			Id = p1.subscriptionProductId,
			Type = ConstantsModule.ROBLOX_SUBSCRIPTION_PRODUCT_TYPE
		},
		ProductTypeDetails = {
			RobloxSubscriptionProductDetails = {
				FeatureConfig = {
					IsRobuxTransferEnabled = false,
					IsTradingEnabled = false,
					IsUgcPublishingEnabled = false
				}
			}
		}
	}
end

return function(p1)
	-- upvalues: RobloxSubscriptionStoreModule (copy), createProductFromParams (copy), LogRobloxSubscriptionUpsellCounterModule (copy), RobloxSubscriptionUpsellTelemetryModule (copy), GetAppFeaturePoliciesFunction (copy), RobloxSubscriptionHeadlessOverlayControllerModule (copy), TransitionToErrorModule (copy), ErrorReasonModule (copy), PromptStateModule (copy), FFlagEnableSubscriptionPurchaseFlowEventIngestModule (copy), LogSubscriptionPurchaseFlowEventModule (copy), FFlagEnableBuyRobuxSdui (copy), PerformRobloxSubscriptionPurchaseModule (copy), CreatePaymentSessionModule (copy)
	local GetResult = RobloxSubscriptionStoreModule.get()
	local EntryContext = p1.entryContext
	GetResult.setRobloxSubscriptionProduct(p1.productDetails or createProductFromParams(p1))
	GetResult.setOnFlowComplete(p1.onFlowComplete)
	GetResult.setPurchaseFlowOptions({
		skipWaitingForPurchaseResult = p1.skipWaitingForPurchaseResult == true
	})
	
	if EntryContext then
		GetResult.setEntryContext(EntryContext)
	end
	LogRobloxSubscriptionUpsellCounterModule(RobloxSubscriptionUpsellTelemetryModule.RobloxSubscriptionUpsellModalInitiatedCounter)
	local DisableBlackbirdEntrypoints = GetAppFeaturePoliciesFunction().getDisableBlackbirdEntrypoints()
	local RenderResult = RobloxSubscriptionHeadlessOverlayControllerModule.render()
	
	if DisableBlackbirdEntrypoints then
		TransitionToErrorModule(ErrorReasonModule.UnsupportedPlatform, "startRobloxSubscriptionPurchaseFromUpsell")
		
		return RenderResult
	end
	GetResult.setPromptState(PromptStateModule.SubscriptionPurchaseRequested)
	
	if FFlagEnableSubscriptionPurchaseFlowEventIngestModule then
		LogSubscriptionPurchaseFlowEventModule("SubscriptionUpsellModalOpen")
	end
	if FFlagEnableBuyRobuxSdui and p1.paymentSessionId ~= nil then
		GetResult.setPaymentSessionId(p1.paymentSessionId)
		PerformRobloxSubscriptionPurchaseModule()
		
		return RenderResult
	else
		CreatePaymentSessionModule(EntryContext):andThen(function(Result)
			-- upvalues: GetResult (copy), PerformRobloxSubscriptionPurchaseModule (upval)
			GetResult.setPaymentSessionId(Result)
			PerformRobloxSubscriptionPurchaseModule()
		end)
		
		return RenderResult
	end
end