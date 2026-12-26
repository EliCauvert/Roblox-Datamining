-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 16.8ms ]]

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local HandleBackButtonActionModule = require(RobloxSubscriptionPurchaseApp.Actions.handleBackButtonAction)
local View = FoundationModule.View
local Sheet = FoundationModule.Sheet
local Text = FoundationModule.Text
local Button = FoundationModule.Button
local GetIconRichTextFunction = FoundationModule.Utility.getIconRichText
local Enums = FoundationModule.Enums
local IconName = Enums.IconName
local FillBehavior = Enums.FillBehavior
local ButtonVariant = Enums.ButtonVariant
local _ = require(RobloxSubscriptionPurchaseApp.types)
local RobloxSubscriptionPriceRowModule = require(script.Parent.RobloxSubscriptionPriceRow)
local RobloxSubscriptionFeatureListModule = require(script.Parent.RobloxSubscriptionFeatureList)
local LegalDisclosureModule = require(script.Parent.LegalDisclosure)
local RobloxSubscriptionStoreModule = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)
local PerformRobloxSubscriptionPurchaseModule = require(RobloxSubscriptionPurchaseApp.Actions.performRobloxSubscriptionPurchase)
local FinalizeRobloxSubscriptionUpsellFlowModule = require(RobloxSubscriptionPurchaseApp.Actions.finalizeRobloxSubscriptionUpsellFlow)
local CompleteRobloxSubscriptionUpsellFlowModule = require(RobloxSubscriptionPurchaseApp.Actions.completeRobloxSubscriptionUpsellFlow)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local LogRobloxSubscriptionUpsellCounterModule = require(RobloxSubscriptionPurchaseApp.Utils.logRobloxSubscriptionUpsellCounter)
local LogSubscriptionPurchaseFlowEventModule = require(RobloxSubscriptionPurchaseApp.Utils.logSubscriptionPurchaseFlowEvent)
local FFlagEnableSubscriptionPurchaseFlowEventIngestModule = require(RobloxSubscriptionPurchaseApp.Flags.FFlagEnableSubscriptionPurchaseFlowEventIngest)
local IsRobloxSubscriptionProductFreeTrialModule = require(RobloxSubscriptionPurchaseApp.Utils.isRobloxSubscriptionProductFreeTrial)
local GetFreeTrialOfferModule = require(RobloxSubscriptionPurchaseApp.Utils.getFreeTrialOffer)
local GetPeriodTypeDisplayLabelModule = require(RobloxSubscriptionPurchaseApp.Utils.getPeriodTypeDisplayLabel)
local RobloxSubscriptionUpsellTelemetryModule = require(RobloxSubscriptionPurchaseApp.Events.RobloxSubscriptionUpsellTelemetry)
local PromptStateModule = require(RobloxSubscriptionPurchaseApp.Enums.PromptState)
local SignalsReactModule = require(Parent.SignalsReact)
local FFlagSupportFreeTrialModule = require(RobloxSubscriptionPurchaseApp.Flags.FFlagSupportFreeTrial)
local FFlagEnablePlusReferralLandingSheet = require(Parent.SharedFlags).FFlagEnablePlusReferralLandingSheet
local FIntPlusReferralRewardRobux = require(Parent.SharedFlags).FIntPlusReferralRewardRobux
local UseReferrerNameModule = require(RobloxSubscriptionPurchaseApp.Hooks.useReferrerName)
local PlusHeroContentModule = require(script.Parent.PlusHeroContent)
local FoundationCloudAssetsModule = require(Parent.FoundationCloudAssets)
local PictogramsPlusRobux = FoundationCloudAssetsModule.Assets["pictograms/plus_robux"]
FoundationCloudAssetsModule.preloadAsset("pictograms/plus_robux")
local FFlagRobloxPlusDynamicFreeTrialLengthModule = require(RobloxSubscriptionPurchaseApp.Flags.FFlagRobloxPlusDynamicFreeTrialLength)
local FFlagEnablePlusReferralLegalDisclosureModule = require(RobloxSubscriptionPurchaseApp.Flags.FFlagEnablePlusReferralLegalDisclosure)
local FFlagTTOnboardingSheetModule = require(RobloxSubscriptionPurchaseApp.Flags.FFlagTTOnboardingSheet)
local FFlagRobloxPlusSheetSubtitleModule = require(RobloxSubscriptionPurchaseApp.Flags.FFlagRobloxPlusSheetSubtitle)
local FFlagRobloxPlusSheetLayoutOptionsModule = require(RobloxSubscriptionPurchaseApp.Flags.FFlagRobloxPlusSheetLayoutOptions)
local RobloxPlusSheetKindModule = require(RobloxSubscriptionPurchaseApp.Enums.RobloxPlusSheetKind)
local TTSheetSlotsModule = require(script.Parent.TTSheetSlots)
local GuiService = game:GetService("GuiService")
local Set = {
	[PromptStateModule.SubscriptionPurchaseInProgress] = true,
	[PromptStateModule.SubscriptionStatusPolling] = true
}
local Config = {
	showTitleIcon = true,
	leadingBenefits = nil,
	showRobuxTransferBenefit = nil,
	showPriceOnCta = false,
	compactLayout = false
}

local function getLayoutOptions(LayoutOptions)
	return {
		showTitleIcon = LayoutOptions.showTitleIcon ~= false,
		leadingBenefits = LayoutOptions.leadingBenefits,
		showRobuxTransferBenefit = LayoutOptions.showRobuxTransferBenefit,
		showPriceOnCta = LayoutOptions.showPriceOnCta == true,
		compactLayout = LayoutOptions.compactLayout == true
	}
end

return function()
	-- upvalues: RobloxSubscriptionStoreModule (copy), SignalsReactModule (copy), FFlagEnablePlusReferralLandingSheet (copy), UseReferrerNameModule (copy), UseLocalizationFunction (copy), FIntPlusReferralRewardRobux (copy), IsRobloxSubscriptionProductFreeTrialModule (copy), FFlagRobloxPlusDynamicFreeTrialLengthModule (copy), GetFreeTrialOfferModule (copy), FFlagRobloxPlusSheetSubtitleModule (copy), FFlagRobloxPlusSheetLayoutOptionsModule (copy), Config (copy), GetPeriodTypeDisplayLabelModule (copy), ReactModule (copy), FFlagEnableSubscriptionPurchaseFlowEventIngestModule (copy), LogSubscriptionPurchaseFlowEventModule (copy), LogRobloxSubscriptionUpsellCounterModule (copy), RobloxSubscriptionUpsellTelemetryModule (copy), PromptStateModule (copy), FinalizeRobloxSubscriptionUpsellFlowModule (copy), CompleteRobloxSubscriptionUpsellFlowModule (copy), PerformRobloxSubscriptionPurchaseModule (copy), Set (copy), GuiService (copy), FFlagTTOnboardingSheetModule (copy), TTSheetSlotsModule (copy), RobloxPlusSheetKindModule (copy), View (copy), Button (copy), FillBehavior (copy), ButtonVariant (copy), LegalDisclosureModule (copy), FFlagSupportFreeTrialModule (copy), FFlagEnablePlusReferralLegalDisclosureModule (copy), Text (copy), PlusHeroContentModule (copy), PictogramsPlusRobux (copy), GetIconRichTextFunction (copy), IconName (copy), RobloxSubscriptionPriceRowModule (copy), RobloxSubscriptionFeatureListModule (copy), Sheet (copy), HandleBackButtonActionModule (copy)
	local GetResult = RobloxSubscriptionStoreModule.get()
	local OnCtaOverride = GetResult.getOnCtaOverride()
	local UseSignalStateResult = SignalsReactModule.useSignalState(GetResult.getPurchaseUIOptions)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(GetResult.getPromptState)
	local UseSignalStateResult2 = if FFlagEnablePlusReferralLandingSheet then SignalsReactModule.useSignalState(GetResult.getReferrerId) else nil
	local UseReferrerNameModuleResult = if FFlagEnablePlusReferralLandingSheet then UseReferrerNameModule(UseSignalStateResult2) else nil
	local UseLocalizationResult = UseLocalizationFunction({
		title = "Feature.RobloxSubscription.Title.GetBlackbird",
		buttonText = "Feature.RobloxSubscription.Action.Subscribe",
		getFreeTrialText = "Feature.RobloxSubscription.Action.TryItForFree",
		referralTitle = if FFlagEnablePlusReferralLandingSheet then "Feature.RobloxSubscription.Heading.ReferralRecipientJoin" else nil,
		referralInvite = if FFlagEnablePlusReferralLandingSheet then {
			"Feature.RobloxSubscription.Description.ReferralRecipientInvite",
			username = UseReferrerNameModuleResult or "",
			amount = tostring(FIntPlusReferralRewardRobux)
		} else nil
	})
	local UseSignalStateResult3 = SignalsReactModule.useSignalState(GetResult.getRobloxSubscriptionProduct)
	local IsRobloxSubscriptionProductFreeTrialModule1 = IsRobloxSubscriptionProductFreeTrialModule(UseSignalStateResult3)
	local FreeTrialOfferModule = if FFlagRobloxPlusDynamicFreeTrialLengthModule then GetFreeTrialOfferModule(UseSignalStateResult3) else nil
	local ReferralInvite = if FFlagEnablePlusReferralLandingSheet and UseReferrerNameModuleResult and UseReferrerNameModuleResult ~= "" then UseLocalizationResult.referralInvite else nil
	local Description = if UseSignalStateResult.description then UseSignalStateResult.description elseif FFlagEnablePlusReferralLandingSheet and ReferralInvite then ReferralInvite else nil
	local Subtitle = if FFlagRobloxPlusSheetSubtitleModule then UseSignalStateResult.subtitle else nil
	local GetFreeTrialText = if IsRobloxSubscriptionProductFreeTrialModule1 then UseLocalizationResult.getFreeTrialText else UseLocalizationResult.buttonText
	local Data = if FFlagRobloxPlusSheetLayoutOptionsModule then {
		showTitleIcon = UseSignalStateResult.showTitleIcon ~= false,
		leadingBenefits = UseSignalStateResult.leadingBenefits,
		showRobuxTransferBenefit = UseSignalStateResult.showRobuxTransferBenefit,
		showPriceOnCta = UseSignalStateResult.showPriceOnCta == true,
		compactLayout = UseSignalStateResult.compactLayout == true
	} else Config
	local ShowTitleIcon = Data.showTitleIcon
	local ShowPriceOnCta = Data.showPriceOnCta
	local CompactLayout = Data.compactLayout
	local LocalizedPriceDisplayString = if ShowPriceOnCta and UseSignalStateResult3 then UseSignalStateResult3.LocalizedPriceDisplayString else nil
	local PeriodType = if ShowPriceOnCta and UseSignalStateResult3 then UseSignalStateResult3.PeriodType else nil
	local HasLocalizedPriceDisplayString: boolean = ShowPriceOnCta and (not IsRobloxSubscriptionProductFreeTrialModule1 and LocalizedPriceDisplayString ~= nil)
	local IsRobloxSubscriptionProductFreeTrialModule1_1 = ShowPriceOnCta and IsRobloxSubscriptionProductFreeTrialModule1
	local UseLocalizationResult1 = if FFlagRobloxPlusSheetLayoutOptionsModule then UseLocalizationFunction({
		periodType = if HasLocalizedPriceDisplayString then GetPeriodTypeDisplayLabelModule(tostring(PeriodType or ""), false) else nil
	}) else nil
	local UseLocalizationResult2 = if FFlagRobloxPlusSheetLayoutOptionsModule then UseLocalizationFunction({
		priceTag = if HasLocalizedPriceDisplayString and UseLocalizationResult1 then {
			"Feature.RobloxSubscription.Label.BlackbirdPriceTag",
			price = LocalizedPriceDisplayString,
			periodType = UseLocalizationResult1.periodType
		} else nil
	}) else nil
	local YOffset = 0
	local Callback = nil
	
	if FFlagRobloxPlusSheetLayoutOptionsModule then
		YOffset, Callback = ReactModule.useState(0)
	end
	local CtaText = if UseSignalStateResult.ctaText then UseSignalStateResult.ctaText elseif HasLocalizedPriceDisplayString and UseLocalizationResult2 then UseLocalizationResult2.priceTag else GetFreeTrialText
	local NoShowLegalDisclosure = UseSignalStateResult.showLegalDisclosure == nil or UseSignalStateResult.showLegalDisclosure
	local NoPurchaseMethodRequired = UseSignalStateResult.noPurchaseMethodRequired ~= nil and UseSignalStateResult.noPurchaseMethodRequired
	local UseResult = ReactModule.useCallback(function(p1)
		-- upvalues: FFlagEnableSubscriptionPurchaseFlowEventIngestModule (upval), LogSubscriptionPurchaseFlowEventModule (upval), LogRobloxSubscriptionUpsellCounterModule (upval), RobloxSubscriptionUpsellTelemetryModule (upval)
		if p1 then
			if FFlagEnableSubscriptionPurchaseFlowEventIngestModule then
				LogSubscriptionPurchaseFlowEventModule("SubscriptionUpsellModalShown")
			end
			LogRobloxSubscriptionUpsellCounterModule(RobloxSubscriptionUpsellTelemetryModule.RobloxSubscriptionUpsellModalShownCounter)
		end
	end, {})
	
	local function onSubscribe()
		-- upvalues: FFlagEnableSubscriptionPurchaseFlowEventIngestModule (upval), LogSubscriptionPurchaseFlowEventModule (upval), LogRobloxSubscriptionUpsellCounterModule (upval), RobloxSubscriptionUpsellTelemetryModule (upval), OnCtaOverride (copy), GetResult (copy), PromptStateModule (upval), FinalizeRobloxSubscriptionUpsellFlowModule (upval), CompleteRobloxSubscriptionUpsellFlowModule (upval), PerformRobloxSubscriptionPurchaseModule (upval)
		if FFlagEnableSubscriptionPurchaseFlowEventIngestModule then
			LogSubscriptionPurchaseFlowEventModule("SubscriptionUpsellSubscribeClicked")
		end
		LogRobloxSubscriptionUpsellCounterModule(RobloxSubscriptionUpsellTelemetryModule.RobloxSubscriptionUpsellModalBuyButtonClickedCounter)
		
		if OnCtaOverride then
			GetResult.setPromptState(PromptStateModule.SubscriptionPurchaseRequested)
			OnCtaOverride(function()
				-- upvalues: GetResult (upval), FinalizeRobloxSubscriptionUpsellFlowModule (upval)
				GetResult.setDidTryPurchasing(true)
				FinalizeRobloxSubscriptionUpsellFlowModule(true)
			end, function()
				-- upvalues: CompleteRobloxSubscriptionUpsellFlowModule (upval)
				CompleteRobloxSubscriptionUpsellFlowModule()
			end)
		else
			PerformRobloxSubscriptionPurchaseModule()
		end
	end
	
	local IsEntry = Set[UseSignalStateResult1] == true
	local HasReferralInvite: boolean = FFlagEnablePlusReferralLandingSheet and ReferralInvite ~= nil
	local IsNotViewportDisplaySizeMatch: boolean = if FFlagEnablePlusReferralLandingSheet then GuiService.ViewportDisplaySize ~= Enum.DisplaySize.Small else false
	local TTSheetSlotsModuleResult = if FFlagTTOnboardingSheetModule then TTSheetSlotsModule({
		purchaseUIOptions = UseSignalStateResult,
		isLoading = IsEntry,
		onActivated = onSubscribe,
		onButtonMounted = UseResult
	}) else nil
	
	if TTSheetSlotsModuleResult and UseSignalStateResult.sheetKind == RobloxPlusSheetKindModule.TT then
		return TTSheetSlotsModuleResult
	else
		local Element = ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = if CompactLayout then "row wrap align-x-center gap-small size-full-0 auto-xy" else "row wrap align-x-center gap-medium size-full-0 auto-xy"
		}, {
			SubscribeButton = ReactModule.createElement(Button, {
				LayoutOrder = 1,
				ref = UseResult,
				text = CtaText,
				onActivated = onSubscribe,
				fillBehavior = FillBehavior.Fill,
				variant = ButtonVariant.Emphasis,
				isLoading = IsEntry
			}),
			LegalDisclosure = if NoShowLegalDisclosure then ReactModule.createElement(LegalDisclosureModule, {
				layoutOrder = 2,
				ctaText = CtaText,
				isFreeTrial = if FFlagSupportFreeTrialModule then IsRobloxSubscriptionProductFreeTrialModule1 else nil,
				isReferral = if FFlagEnablePlusReferralLegalDisclosureModule then HasReferralInvite else nil,
				shortenFreeTrialTerms = NoPurchaseMethodRequired,
				trialDuration = if FreeTrialOfferModule then FreeTrialOfferModule.Duration else nil,
				trialPeriodType = if FreeTrialOfferModule then FreeTrialOfferModule.PeriodType else nil,
				billingPeriodType = if FreeTrialOfferModule and UseSignalStateResult3 then UseSignalStateResult3.PeriodType else nil
			}) else nil
		})
		local Data1 = {
			Subtitle = if Subtitle then ReactModule.createElement(Text, {
				LayoutOrder = 0,
				tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
				Text = Subtitle
			}) else nil,
			HeroContent = if HasReferralInvite then ReactModule.createElement(PlusHeroContentModule, {
				layoutOrder = 1,
				titleRichText = true,
				pictogram = PictogramsPlusRobux,
				title = `{UseLocalizationResult.referralTitle} {GetIconRichTextFunction(IconName.Robux)} {tostring(FIntPlusReferralRewardRobux)}`,
				subtitle = ReferralInvite
			}) else nil,
			PriceRow = if HasReferralInvite then ReactModule.createElement(RobloxSubscriptionPriceRowModule, {
				layoutOrder = if FFlagEnablePlusReferralLandingSheet then 4 else 1,
				isFreeTrial = IsRobloxSubscriptionProductFreeTrialModule1
			}) elseif Description == nil or not IsRobloxSubscriptionProductFreeTrialModule1_1 then if Description == nil then ReactModule.createElement(RobloxSubscriptionPriceRowModule, {
				layoutOrder = if FFlagEnablePlusReferralLandingSheet then 4 else 1,
				isFreeTrial = IsRobloxSubscriptionProductFreeTrialModule1
			}) else ReactModule.createElement(Text, {
				tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
				LayoutOrder = if FFlagEnablePlusReferralLandingSheet then 4 else 1,
				Text = Description
			}) else ReactModule.createElement(View, {
				tag = "col gap-small size-full-0 auto-y",
				LayoutOrder = if FFlagEnablePlusReferralLandingSheet then 4 else 1
			}, {
				Description = ReactModule.createElement(Text, {
					LayoutOrder = 1,
					tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
					Text = Description
				}),
				TrialPriceRow = ReactModule.createElement(RobloxSubscriptionPriceRowModule, {
					layoutOrder = 2,
					isFreeTrial = IsRobloxSubscriptionProductFreeTrialModule1
				})
			}),
			FeatureList = ReactModule.createElement(RobloxSubscriptionFeatureListModule, {
				layoutOrder = if FFlagEnablePlusReferralLandingSheet then 5 else 2,
				noPurchaseMethodRequired = NoPurchaseMethodRequired,
				compact = HasReferralInvite and IsNotViewportDisplaySizeMatch,
				leadingBenefits = Data.leadingBenefits,
				showRobuxTransfer = Data.showRobuxTransferBenefit,
				dense = if CompactLayout then true else nil
			}),
			Actions = if CompactLayout then ReactModule.createElement(View, {
				LayoutOrder = 6,
				tag = "size-full-0 auto-y padding-top-medium padding-bottom-medium"
			}, { ActionsContainer = Element }) else nil
		}
		
		return {
			Header = ReactModule.createElement(Sheet.Header, { hasCloseAffordance = true }, {
				View = if HasReferralInvite then nil else ReactModule.createElement(View, { LayoutOrder = 1, tag = "row gap-small auto-xy" }, {
					BackButton = if UseSignalStateResult.showBackButton then ReactModule.createElement(Text, {
						LayoutOrder = 1,
						tag = "gap-small auto-xy text-heading-small text-align-x-center content-emphasis",
						RichText = true,
						Text = `{GetIconRichTextFunction(IconName.ChevronLargeLeft)}`,
						onActivated = HandleBackButtonActionModule
					}) else nil,
					Title = ReactModule.createElement(Text, {
						LayoutOrder = 2,
						tag = "auto-xy text-heading-small text-align-x-center content-emphasis",
						RichText = true,
						Text = if ShowTitleIcon then `{GetIconRichTextFunction(IconName.RobloxPlus)} {UseSignalStateResult.title or UseLocalizationResult.title}` else UseSignalStateResult.title or UseLocalizationResult.title
					})
				})
			}),
			Content = ReactModule.createElement(Sheet.Content, { LayoutOrder = 2 }, {
				ContentContainer = if CompactLayout then ReactModule.createElement(View, { Size = UDim2.new(1, 0, 0, YOffset) }, {
					Measured = ReactModule.createElement(View, {
						tag = "col size-full-0 auto-y",
						onAbsoluteSizeChanged = function(Frame)
							-- upvalues: Callback (ref)
							Callback((math.ceil(Frame.AbsoluteSize.Y)))
						end
					}, Data1)
				}) else ReactModule.createElement(View, {
					tag = if HasReferralInvite and not IsNotViewportDisplaySizeMatch then "col gap-xsmall size-full-0 auto-y padding-bottom-large" elseif HasReferralInvite and IsNotViewportDisplaySizeMatch then "col gap-xsmall size-full-0" elseif Description == nil then if Subtitle == nil then "col" else "col gap-small size-full-0 auto-y" else "col size-full-0 auto-y",
					Size = if HasReferralInvite and IsNotViewportDisplaySizeMatch then UDim2.new(1, 0, 0, 300) elseif HasReferralInvite or Description ~= nil then nil elseif Subtitle == nil then UDim2.new(1, 0, 0, 140) else nil
				}, Data1)
			}),
			Actions = if CompactLayout then nil else ReactModule.createElement(Sheet.Actions, { LayoutOrder = 3 }, { ActionsContainer = Element })
		}
	end
end