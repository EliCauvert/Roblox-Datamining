-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local ComponentsModule = require(script.Components)
local _ = require(script.Types)

return {
	InAppSocialUpsellOverlayWrapper = require(script.Components).InAppSocialUpsellOverlayWrapper,
	UpsellBanner = ComponentsModule.UpsellBanner,
	UpsellOverlay = ComponentsModule.UpsellOverlay,
	SocialUpsellEventReceiver = ComponentsModule.SocialUpsellEventReceiver,
	Analytics = {
		SocialUpsellAnalytics = require(script.Analytics.SocialUpsellAnalytics),
		Enum = require(script.Analytics.Enum)
	},
	Enum = require(script.Enum),
	Utils = {
		createCommonSocialUpsellBannerConfig = require(script.Utils.createCommonSocialUpsellBannerConfig),
		createBannerConfigFromUpsellCardVariation = require(script.Utils.createBannerConfigFromUpsellCardVariation),
		manuallyInvokeAmpUpsell = require(script.Utils.manuallyInvokeAmpUpsell)
	},
	Signals = {
		GetAgeVerifiedChangedSignal = require(script.Signals.GetAgeVerifiedChangedSignal)
	},
	Thunks = require(script.Thunks),
	Enums = require(script.Enum),
	Hooks = require(script.Hooks),
	Constants = require(script.Constants),
	Overlay = {
		initializeInExpOverlay = require(script.Utils.initializeInExpOverlay),
		getOverlayStore = require(script.Store.getOverlayStore),
		OverlayTypes = require(script.Constants).OVERLAY_TYPES
	},
	["jest.config"] = script["jest.config"]
}