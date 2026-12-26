-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local _ = require(script.Common.Types)

return {
	useVpcLauncher = function()
		return require(script.useVpcLauncher)()
	end,
	AccountSettingsUpsell = require(script.Components.Upsells.AccountSettingsUpsell),
	VPCUpsellContainer = require(script.Components.Upsells.ParentalRequest.VPCUpsellContainer),
	VPCPrologue = require(script.Components.Prologues.VPCPrologue),
	WizardContainer = require(script.Components.WizardContainer),
	FAEUpsellContainer = require(script.Components.Upsells.FacialAgeEstimation.FAEUpsellContainer),
	OpenAmpWizardContainer = require(script.Common.OpenAmpWizardContainer),
	AmpWizardLaunchReceiver = require(script.Components.AmpWizardLaunchReceiver),
	AmpEnums = require(script.Common.Enums),
	AmpApiProvider = require(script.Common.AmpApiProvider),
	IDVUpsellContainer = require(script.Components.Upsells.IdentityVerification.IDVUpsellContainer),
	GetFFlagEnableAmpEmailUpsellSupport = require(script.Flags.GetFFlagEnableAmpEmailUpsellSupport),
	GetFFlagEnableAmpIDVUpsellSupport = require(script.Flags.GetFFlagEnableAmpIDVUpsellSupport),
	GetFFlagEnableAmpSubscriptionUpsell = require(script.Flags.GetFFlagEnableAmpSubscriptionUpsell),
	InExpAmpWizardController = require(script.Components.InExpAmpWizardController),
	GetFFlagEnableAmpVPCPrologue = require(script.Flags.GetFFlagEnableAmpVPCPrologue),
	GetFFlagEnableReusableVPCPrologue = require(script.Flags.GetFFlagEnableReusableVPCPrologue),
	GetFFlagEnableAmpWizardVPCNavigationFix = require(script.Flags.GetFFlagEnableAmpWizardVPCNavigationFix),
	AmpWizardUserMismatchModal = require(script.Components.AmpWizardUserMismatchModal),
	["jest.config"] = script["jest.config"]
}