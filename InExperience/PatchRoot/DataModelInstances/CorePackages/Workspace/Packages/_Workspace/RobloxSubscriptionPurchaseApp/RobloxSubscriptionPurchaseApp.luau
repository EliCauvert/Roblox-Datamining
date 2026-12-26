-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local v1 = script
local RobloxSubscriptionFlowCompleteReasonModule = require(v1.Enums.RobloxSubscriptionFlowCompleteReason)
local SurfaceNameModule = require(v1.Enums.SurfaceName)
local SurfaceContextModule = require(v1.Enums.SurfaceContext)
local PurchaseClientSessionIdTypeModule = require(v1.Enums.PurchaseClientSessionIdType)
local SubscriptionGrantTypeModule = require(v1.Enums.SubscriptionGrantType)
local RobloxPlusSheetKindModule = require(v1.Enums.RobloxPlusSheetKind)
local CampaignStringsLoadingStatusModule = require(v1.Enums.CampaignStringsLoadingStatus)
local Parent = v1.Parent
local FFlagEnablePlusReferralEntrypointTelemetry = require(Parent.SharedFlags).FFlagEnablePlusReferralEntrypointTelemetry
local EntrypointModule = if FFlagEnablePlusReferralEntrypointTelemetry then require(v1.Enums.Entrypoint) else nil
local FFlagTTOnboardingSheetModule = require(v1.Flags.FFlagTTOnboardingSheet)
local BlackbirdUpsellBannerModule = require(v1.Components.BlackbirdUpsellBanner)
local RobloxPlusUpsellBannerModule = require(v1.Components.RobloxPlusUpsellBanner)
local GetRobloxSubscriptionProductsModule = require(v1.Network.getRobloxSubscriptionProducts)
local _ = require(v1.types)

return {
	initiateRobloxSubscriptionPurchase = require(script.Flows.initiateRobloxSubscriptionPurchase),
	resetRobloxSubscriptionPurchaseConfiguration = function()
		require(script.Flows.resetRobloxSubscriptionPurchaseConfiguration)()
	end,
	openTTSheet = if FFlagTTOnboardingSheetModule then require(script.Flows.openTTSheet) else nil,
	startRobloxSubscriptionPurchaseFromUpsell = require(script.Flows.startRobloxSubscriptionPurchaseFromUpsell),
	SurfaceContext = SurfaceContextModule,
	SurfaceName = SurfaceNameModule,
	Entrypoint = if FFlagEnablePlusReferralEntrypointTelemetry then EntrypointModule else nil,
	PurchaseClientSessionIdType = PurchaseClientSessionIdTypeModule,
	RobloxSubscriptionFlowCompleteReason = RobloxSubscriptionFlowCompleteReasonModule,
	SubscriptionGrantType = SubscriptionGrantTypeModule,
	RobloxPlusSheetKind = RobloxPlusSheetKindModule,
	CampaignStringsLoadingStatus = CampaignStringsLoadingStatusModule,
	Flags = {
		FFlagTTOnboardingSheet = require(v1.Flags.FFlagTTOnboardingSheet),
		FFlagClaimSheetWaitForCampaignStrings = require(v1.Flags.FFlagClaimSheetWaitForCampaignStrings),
		FFlagSubscriptionSheetCampaignLocalizations = require(Parent.SharedFlags).FFlagSubscriptionSheetCampaignLocalizations,
		FFlagRobloxPlusSheetLayoutOptions = require(v1.Flags.FFlagRobloxPlusSheetLayoutOptions)
	},
	Components = {
		BlackbirdUpsellBanner = BlackbirdUpsellBannerModule,
		RobloxPlusUpsellBanner = RobloxPlusUpsellBannerModule
	},
	Network = {
		getRobloxSubscriptionProducts = GetRobloxSubscriptionProductsModule,
		claimTrial = require(v1.Network.claimTrial)
	},
	RobloxSubscriptionSignals = require(v1.Store.RobloxSubscriptionSignals),
	CampaignLocalizations = require(v1.Store.CampaignLocalizations),
	Utils = {
		getSubscriptionPurchaseCloseCallback = require(v1.Utils.getSubscriptionPurchaseCloseCallback)
	},
	["jest.config"] = script["jest.config"]
}