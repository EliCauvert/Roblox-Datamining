-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local Parent = script:FindFirstAncestor("InterstitialAdPlayer").Parent
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local ResponsiveModule = require(Parent.Responsive)
local Button = FoundationModule.Button
local Dialog = FoundationModule.Dialog
local Text = FoundationModule.Text
local View = FoundationModule.View
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local DialogSize = FoundationModule.Enums.DialogSize
local InputSize = FoundationModule.Enums.InputSize
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
local UseFocusRootFunction = FocusNavigationUtilsModule.useFocusRoot
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local LuaAppInterstitialAdLocalizedCopy = game:DefineFastFlag("LuaAppInterstitialAdLocalizedCopy", false)
local YouAreSeeingThisAdBasedOnNonPersonalizedFactorsThatMayIncludeDeviceInfoLocationAndAgeToServeYouAppropriateContentToChangeYourAdPreferencesVisitThePrivacyContentMaturityPageUnderAccountSettings = if LuaAppInterstitialAdLocalizedCopy then nil else "You are seeing this ad based on non-personalized factors that may include device info, location, and age to serve you appropriate content. To change your Ad Preferences, visit the \"Privacy & Content Maturity\" page under account settings."
local ThisMayDisconnectYouFromCurrentExperienceAndPreventYouFromRejoiningTheSameServerWithYourFriendsLater = if LuaAppInterstitialAdLocalizedCopy then nil else "This may disconnect you from current experience and prevent you from rejoining the same server with your friends later."

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), LuaAppInterstitialAdLocalizedCopy (copy), UseFocusRootFunction (copy), FocusNavigableSurfaceIdentifierEnum (copy), ResponsiveModule (copy), YouAreSeeingThisAdBasedOnNonPersonalizedFactorsThatMayIncludeDeviceInfoLocationAndAgeToServeYouAppropriateContentToChangeYourAdPreferencesVisitThePrivacyContentMaturityPageUnderAccountSettings (copy), ReactModule (copy), Dialog (copy), DialogSize (copy), View (copy), Button (copy), ButtonVariant (copy), InputSize (copy), Text (copy), ThisMayDisconnectYouFromCurrentExperienceAndPreventYouFromRejoiningTheSameServerWithYourFriendsLater (copy)
	local AdvertiserName = if p1.payerName == "" then p1.advertiserName else p1.payerName
	local UseLocalizationResult = UseLocalizationFunction(if LuaAppInterstitialAdLocalizedCopy then {
		Title = "CoreScripts.Ads.Label.WhyThisAd",
		LearnMore = "InGame.CommonUI.Badge.Popup.LearnMoreLink",
		Disclosure = "CoreScripts.Ads.Label.InterstitialAdDisclosure",
		LeaveWarning = "CoreScripts.Ads.Label.InterstitialLeaveWarning",
		PaidForBy = {
			"CoreScripts.Ads.Label.InterstitialAdPaidForBy",
			PayerName = AdvertiserName
		}
	} else {
		Title = "CoreScripts.Ads.Label.WhyThisAd",
		LearnMore = "InGame.CommonUI.Badge.Popup.LearnMoreLink"
	})
	local UseFocusRootResult = UseFocusRootFunction({
		isAutoFocusRoot = true,
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp
	})
	local IsUsePreferredInputResultMatch = ResponsiveModule.usePreferredInput() == ResponsiveModule.Input.Directional
	local IsNotLearnMoreUrlMatch = p1.learnMoreUrl ~= ""
	local Disclosure = if LuaAppInterstitialAdLocalizedCopy then if AdvertiserName == "" then UseLocalizationResult.Disclosure else `{UseLocalizationResult.Disclosure} {UseLocalizationResult.PaidForBy}` elseif AdvertiserName == "" then YouAreSeeingThisAdBasedOnNonPersonalizedFactorsThatMayIncludeDeviceInfoLocationAndAgeToServeYouAppropriateContentToChangeYourAdPreferencesVisitThePrivacyContentMaturityPageUnderAccountSettings else `{YouAreSeeingThisAdBasedOnNonPersonalizedFactorsThatMayIncludeDeviceInfoLocationAndAgeToServeYouAppropriateContentToChangeYourAdPreferencesVisitThePrivacyContentMaturityPageUnderAccountSettings} This sponsorship was paid for by {AdvertiserName}.`
	
	return ReactModule.createElement(Dialog.Root, {
		disablePortal = false,
		hasBackdrop = true,
		ref = UseFocusRootResult,
		size = DialogSize.Small,
		onClose = if IsUsePreferredInputResultMatch then nil else p1.onClose
	}, {
		Title = ReactModule.createElement(Dialog.Title, { text = UseLocalizationResult.Title }),
		Content = ReactModule.createElement(Dialog.Content, nil, {
			Column = ReactModule.createElement(View, { tag = "col gap-large size-full-0 auto-y" }, {
				Body = ReactModule.createElement(Dialog.Text, { LayoutOrder = 1, Text = Disclosure }),
				LearnMore = if IsNotLearnMoreUrlMatch then ReactModule.createElement(View, {
					LayoutOrder = 2,
					tag = "col gap-medium size-full-0 auto-y"
				}, {
					Button = ReactModule.createElement(Button, {
						LayoutOrder = 1,
						icon = "arrow-up-right-from-square",
						text = UseLocalizationResult.LearnMore,
						variant = ButtonVariant.Utility,
						size = InputSize.Medium,
						onActivated = function()
							-- upvalues: p1 (copy)
							p1.onLearnMore(p1.learnMoreUrl)
						end
					}),
					LeaveWarning = ReactModule.createElement(Text, {
						LayoutOrder = 2,
						tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-default",
						Text = if LuaAppInterstitialAdLocalizedCopy then UseLocalizationResult.LeaveWarning else ThisMayDisconnectYouFromCurrentExperienceAndPreventYouFromRejoiningTheSameServerWithYourFriendsLater
					})
				}) else nil
			})
		})
	})
end