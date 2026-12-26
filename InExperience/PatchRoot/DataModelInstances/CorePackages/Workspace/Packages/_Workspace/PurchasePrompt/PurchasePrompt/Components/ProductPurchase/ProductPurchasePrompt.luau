-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.8ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local ReactModule = require(Parent.React)
local UseMemoFunction = ReactModule.useMemo
local UseEffectFunction = ReactModule.useEffect
local UIBloxModule = require(Parent.UIBlox)
local InteractiveAlert = UIBloxModule.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBloxModule.App.Button.Enum.ButtonType
local LocalizationService = game:GetService("LocalizationService")
local LocalizationModule = require(Parent.Localization)
local LocalizationProvider = LocalizationModule.LocalizationProvider
local Localization = require(Parent.RobloxAppLocales).Localization
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local PromptStateModule = require(PurchasePrompt.Enums.PromptState)
local PurchaseErrorModule = require(PurchasePrompt.Enums.PurchaseError)
local IAPExperienceModule = require(Parent.IAPExperience)
local FormatEconomicRestrictionTextFunction = IAPExperienceModule.Utility.formatEconomicRestrictionText
local AddEconomicRestrictionKeysToLocalizationFunction = IAPExperienceModule.Utility.addEconomicRestrictionKeysToLocalization
local FormatTextWithParamsModule = require(PurchasePrompt.Utils.formatTextWithParams)
local EconomicRestrictionsCounter = IAPExperienceModule.Counters.EconomicRestrictionsCounter
local UniversalEconomicRestrictionsCounter = EconomicRestrictionsCounter.UniversalEconomicRestrictionsCounter
local EconomicRestrictionsSurface = EconomicRestrictionsCounter.EconomicRestrictionsSurface
local _ = IAPExperienceModule.Counters.ProductPurchasePromptCounter.ProductPurchasePromptCounter
local Default = require(Parent.LoggingProtocol).default
local FFlagPurchaseModalTimedOptionExtension = require(Parent.SharedFlags).FFlagPurchaseModalTimedOptionExtension
local UnifiedPurchaseCompletionModal = IAPExperienceModule.UnifiedPurchaseCompletionModal
local UnifiedPurchaseCompletionModalV2 = IAPExperienceModule.UnifiedPurchaseCompletionModalV2
local _ = require(PurchasePrompt.Flags.FFlagFixPurchasingErrorCounter)
local _ = require(PurchasePrompt.Flags.FFlagAddSurfaceAndProductTypeToPromptCounter)
local LogProductPurchasePromptCounterModule = require(PurchasePrompt.Utils.logProductPurchasePromptCounter)
local _ = require(Parent.SharedFlags).FFlagAddCenterDialogForUnifiedPurchaseModal
local AppContextModule = require(PurchasePrompt.Utils.AppContext)
local FFlagAddCenterDialogForUnifiedPurchaseModal = require(Parent.SharedFlags).FFlagAddCenterDialogForUnifiedPurchaseModal
local FFlagEnableDevProductPendingProductsLimitExceededInUnifiedPurchase = require(Parent.SharedFlags).FFlagEnableDevProductPendingProductsLimitExceededInUnifiedPurchase
local FFlagLuaAppsEnablePromptVIPServerPurchase = require(Parent.SharedFlags).FFlagLuaAppsEnablePromptVIPServerPurchase

local function getPurchaseErrorText(PurchaseInfo, PurchaseError)
	-- upvalues: PurchaseErrorModule (copy), FFlagLuaAppsEnablePromptVIPServerPurchase (copy)
	return if PurchaseError == PurchaseErrorModule.CannotGetBalance then PurchaseInfo.PurchaseErrorCannotGetBalanceText elseif PurchaseError == PurchaseErrorModule.CannotGetItemPrice then PurchaseInfo.PurchaseErrorCannotGetItemPriceText elseif PurchaseError == PurchaseErrorModule.NotForSale then PurchaseInfo.PurchaseErrorNotForSaleText elseif PurchaseError == PurchaseErrorModule.NotForSaleHere then PurchaseInfo.PurchaseErrorNotForSaleHereText elseif PurchaseError == PurchaseErrorModule.AlreadyOwn then PurchaseInfo.PurchaseErrorAlreadyOwnText elseif PurchaseError == PurchaseErrorModule.Under13 then PurchaseInfo.PurchaseErrorUnder13Text elseif PurchaseError == PurchaseErrorModule.Limited then PurchaseInfo.PurchaseErrorLimitedText elseif PurchaseError == PurchaseErrorModule.ThirdPartyDisabled then PurchaseInfo.PurchaseErrorThirdPartyDisabledText elseif PurchaseError == PurchaseErrorModule.NotEnoughRobux then PurchaseInfo.PurchaseErrorNotEnoughRobuxText elseif PurchaseError == PurchaseErrorModule.NotEnoughRobuxXbox then PurchaseInfo.PurchaseErrorNotEnoughRobuxXboxText elseif PurchaseError == PurchaseErrorModule.NotEnoughRobuxNoUpsell then PurchaseInfo.PurchaseErrorNotEnoughRobuxNoUpsellText elseif PurchaseError == PurchaseErrorModule.TwoFactorNeeded then PurchaseInfo.PurchaseErrorTwoFactorNeededText elseif PurchaseError == PurchaseErrorModule.TwoFactorNeededSettings then PurchaseInfo.PurchaseErrorTwoFactorNeededSettingsText elseif PurchaseError == PurchaseErrorModule.UnknownFailure then PurchaseInfo.PurchaseErrorUnknownFailureText elseif PurchaseError == PurchaseErrorModule.UnknownFailureNoItemName then PurchaseInfo.PurchaseErrorUnknownFailureNoItemNameText elseif PurchaseError == PurchaseErrorModule.PurchaseDisabled then PurchaseInfo.PurchaseErrorPurchaseDisabledText elseif PurchaseError == PurchaseErrorModule.InvalidFunds then PurchaseInfo.PurchaseErrorInvalidFundsText elseif PurchaseError == PurchaseErrorModule.InvalidFundsUnknown then PurchaseInfo.PurchaseErrorInvalidFundsUnknownText elseif PurchaseError == PurchaseErrorModule.PremiumOnly then PurchaseInfo.PurchaseErrorPremiumOnlyText elseif FFlagLuaAppsEnablePromptVIPServerPurchase and PurchaseError == PurchaseErrorModule.VIPServerUnavailable then PurchaseInfo.PurchaseErrorVIPServerUnavailableText elseif FFlagLuaAppsEnablePromptVIPServerPurchase and PurchaseError == PurchaseErrorModule.UnsupportedInStudio then PurchaseInfo.PurchaseErrorUnsupportedInStudioText elseif FFlagLuaAppsEnablePromptVIPServerPurchase and PurchaseError == PurchaseErrorModule.VIPServerTooManyFreeServersOnGame then PurchaseInfo.PurchaseErrorVIPServerTooManyFreeServersOnGameText elseif FFlagLuaAppsEnablePromptVIPServerPurchase and PurchaseError == PurchaseErrorModule.VIPServerTooManyTotalActiveFreeServers then PurchaseInfo.PurchaseErrorVIPServerTooManyTotalActiveFreeServersText else PurchaseInfo.PurchaseErrorUnknownFailureNoItemNameText
end

local function getModalContent(PurchaseInfo, p1)
	-- upvalues: PromptStateModule (copy), FFlagPurchaseModalTimedOptionExtension (copy), FormatTextWithParamsModule (copy), PurchaseErrorModule (copy), FormatEconomicRestrictionTextFunction (copy), FFlagEnableDevProductPendingProductsLimitExceededInUnifiedPurchase (copy), getPurchaseErrorText (copy)
	local PromptState = p1.promptState
	local PurchaseError = p1.purchaseError
	local IsGenericChallengeResponseFunction = p1.isGenericChallengeResponse
	local ProductInfo = p1.productInfo
	
	return if PromptState == PromptStateModule.PurchaseComplete then if p1.useUnifiedPurchaseCompletionModal then if p1.isMultiItem then {
		messageText = PurchaseInfo.MultiItemPurchaseCompleteBody,
		titleText = PurchaseInfo.PurchaseCompleteTitle
	} elseif FFlagPurchaseModalTimedOptionExtension and p1.completionMessage then {
		messageText = p1.completionMessage,
		titleText = PurchaseInfo.PurchaseCompleteTitle
	} else {
		messageText = FormatTextWithParamsModule(PurchaseInfo.PurchaseCompleteBody, { ITEM_NAME = p1.productInfo.name }),
		titleText = PurchaseInfo.PurchaseCompleteTitle
	} else {
		messageText = FormatTextWithParamsModule(PurchaseInfo.PurchaseCompleteSucceededText, { ITEM_NAME = p1.productInfo.name }),
		titleText = PurchaseInfo.BuyItemTitle
	} elseif PromptState == PromptStateModule.U13PaymentModal then {
		messageText = PurchaseInfo.ScaryModalOneText,
		titleText = PurchaseInfo.BuyItemTitle
	} elseif PromptState == PromptStateModule.U13MonthlyThreshold1Modal then {
		messageText = PurchaseInfo.ScaryModalTwoText,
		titleText = PurchaseInfo.BuyItemTitle
	} elseif PromptState == PromptStateModule.U13MonthlyThreshold2Modal then {
		messageText = PurchaseInfo.ScaryModalParentalText,
		titleText = PurchaseInfo.BuyItemTitle
	} elseif PromptState == PromptStateModule.ParentalConsentWarningPaymentModal13To17 then {
		messageText = PurchaseInfo.ParentalConsentText,
		titleText = PurchaseInfo.BuyItemTitle
	} elseif PromptState == PromptStateModule.Error then if PurchaseError == PurchaseErrorModule.UnknownFailure then {
		messageText = FormatTextWithParamsModule(PurchaseInfo.PurchaseErrorUnknownFailureText, { ITEM_NAME = ProductInfo.name }),
		titleText = PurchaseInfo.ErrorTitle
	} elseif PurchaseError == PurchaseErrorModule.TwoFactorNeededSettings or IsGenericChallengeResponseFunction(PurchaseError) then {
		messageText = PurchaseInfo.Enable2SVLogoutText,
		titleText = PurchaseInfo.ErrorTitle
	} elseif PurchaseError == PurchaseErrorModule.EconomicRestriction then {
		messageText = FormatEconomicRestrictionTextFunction(PurchaseInfo, {
			violationType = p1.economicRestrictionError.violationType,
			timeoutMinutes = p1.economicRestrictionError.timeoutMinutes
		}, true),
		titleText = PurchaseInfo.ErrorTitle
	} elseif FFlagEnableDevProductPendingProductsLimitExceededInUnifiedPurchase and PurchaseError == PurchaseErrorModule.PendingProductsLimitExceeded then {
		messageText = PurchaseInfo.DevProductPendingProductsLimitExceededMessageText,
		titleText = PurchaseInfo.DevProductPendingProductsLimitExceededTitleText
	} else {
		messageText = getPurchaseErrorText(PurchaseInfo, PurchaseError),
		titleText = PurchaseInfo.ErrorTitle
	} else {
		messageText = PurchaseInfo.PurchaseErrorUnknownFailureNoItemNameText,
		titleText = PurchaseInfo.ErrorTitle
	}
end

local function getButtonStackInfo(p1, PurchaseInfo)
	-- upvalues: ButtonType (copy)
	return if p1.includeCancelButton then {
		{
			props = {
				onActivated = p1.cancelButtonPressed,
				text = PurchaseInfo.CancelPurchaseText,
				inputIcon = if p1.isGamepadEnabled then "rbxasset://textures/ui/Controls/DesignSystem/ButtonB.png" else nil
			}
		},
		{
			buttonType = ButtonType.PrimarySystem,
			props = {
				onActivated = p1.confirmButtonPressed,
				text = PurchaseInfo.OkButtonText,
				inputIcon = if p1.isGamepadEnabled then "rbxasset://textures/ui/Controls/DesignSystem/ButtonA.png" else nil
			}
		}
	} else {
		{
			buttonType = ButtonType.PrimarySystem,
			props = {
				onActivated = p1.confirmButtonPressed,
				text = PurchaseInfo.OkButtonText,
				inputIcon = if p1.isGamepadEnabled then "rbxasset://textures/ui/Controls/DesignSystem/ButtonA.png" else nil
			}
		}
	}
end

local function ProductPurchasePrompt(p1)
	-- upvalues: FFlagLuaAppsEnablePromptVIPServerPurchase (copy), FFlagEnableDevProductPendingProductsLimitExceededInUnifiedPurchase (copy), AddEconomicRestrictionKeysToLocalizationFunction (copy), UseLocalizationFunction (copy), UseMemoFunction (copy), getModalContent (copy), UseEffectFunction (copy), LogProductPurchasePromptCounterModule (copy), PurchaseErrorModule (copy), Default (copy), UniversalEconomicRestrictionsCounter (copy), EconomicRestrictionsSurface (copy), PromptStateModule (copy), FFlagAddCenterDialogForUnifiedPurchaseModal (copy), AppContextModule (copy), ReactModule (copy), UnifiedPurchaseCompletionModalV2 (copy), UnifiedPurchaseCompletionModal (copy), InteractiveAlert (copy), getButtonStackInfo (copy)
	local PurchaseInfo = {
		PurchaseCompleteTitle = "IAPExperience.PurchasePrompt.Title.PurchaseCompleted",
		PurchaseCompleteBody = "IAPExperience.PurchasePrompt.Body.PurchaseCompleted",
		PurchaseCompleteSucceededText = "CoreScripts.PurchasePrompt.PurchaseMessage.Succeeded",
		BuyItemTitle = "CoreScripts.PurchasePrompt.Title.BuyItem",
		VerificationRequiredTitle = "CoreScripts.PurchasePrompt.Title.VerificationRequired",
		OkButtonText = "CoreScripts.PurchasePrompt.Button.OK",
		SettingsButtonText = "CoreScripts.PurchasePrompt.Button.Settings",
		CancelPurchaseText = "CoreScripts.PurchasePrompt.CancelPurchase.Cancel",
		ErrorTitle = "CoreScripts.PremiumModal.Title.Error",
		ScaryModalOneText = "CoreScripts.PurchasePrompt.PurchaseDetails.ScaryModalOne",
		ScaryModalTwoText = "CoreScripts.PurchasePrompt.PurchaseDetails.ScaryModalTwo",
		ScaryModalParentalText = "CoreScripts.PurchasePrompt.PurchaseDetails.ScaryModalParental",
		Enable2SVLogoutText = "CoreScripts.PurchasePrompt.PurchaseFailed.Enable2SVLogout",
		PurchaseErrorCannotGetBalanceText = "CoreScripts.PurchasePrompt.PurchaseFailed.CannotGetBalance",
		PurchaseErrorCannotGetItemPriceText = "CoreScripts.PurchasePrompt.PurchaseFailed.CannotGetItemPrice",
		PurchaseErrorNotForSaleText = "CoreScripts.PurchasePrompt.PurchaseFailed.NotForSale",
		PurchaseErrorNotForSaleHereText = "CoreScripts.PurchasePrompt.PurchaseFailed.NotForSaleHere",
		PurchaseErrorAlreadyOwnText = "CoreScripts.PurchasePrompt.PurchaseFailed.AlreadyOwn",
		PurchaseErrorUnder13Text = "CoreScripts.PurchasePrompt.PurchaseFailed.Under13",
		PurchaseErrorLimitedText = "CoreScripts.PurchasePrompt.PurchaseFailed.Limited",
		PurchaseErrorThirdPartyDisabledText = "CoreScripts.PurchasePrompt.PurchaseFailed.ThirdPartyDisabled",
		PurchaseErrorNotEnoughRobuxText = "CoreScripts.PurchasePrompt.PurchaseFailed.NotEnoughRobux",
		PurchaseErrorNotEnoughRobuxXboxText = "CoreScripts.PurchasePrompt.PurchaseFailed.NotEnoughRobuxXbox",
		PurchaseErrorNotEnoughRobuxNoUpsellText = "CoreScripts.PurchasePrompt.PurchaseFailed.NotEnoughRobuxNoUpsell",
		PurchaseErrorTwoFactorNeededText = "CoreScripts.PurchasePrompt.PurchaseFailed.Enable2SV",
		PurchaseErrorTwoFactorNeededSettingsText = "CoreScripts.PurchasePrompt.PurchaseFailed.Enable2SV",
		PurchaseErrorUnknownFailureText = "CoreScripts.PurchasePrompt.PurchaseFailed.UnknownFailure",
		PurchaseErrorUnknownFailureNoItemNameText = "CoreScripts.PurchasePrompt.PurchaseFailed.UnknownFailureNoItemName",
		PurchaseErrorPurchaseDisabledText = "CoreScripts.PurchasePrompt.PurchaseFailed.PurchaseDisabled",
		PurchaseErrorInvalidFundsText = "CoreScripts.PurchasePrompt.PurchaseFailed.InvalidFunds",
		PurchaseErrorInvalidFundsUnknownText = "CoreScripts.PurchasePrompt.PurchaseFailed.InvalidFunds",
		PurchaseErrorPremiumOnlyText = "CoreScripts.PurchasePrompt.PurchaseFailed.PremiumOnly",
		PurchaseErrorVIPServerUnavailableText = "Feature.PrivateServers.Description.VipServersNotSupported",
		PurchaseErrorUnsupportedInStudioText = "Feature.PrivateServers.Description.PrivateServerPurchaseUnavailableInStudio",
		PurchaseErrorVIPServerTooManyFreeServersOnGameText = if FFlagLuaAppsEnablePromptVIPServerPurchase then "Feature.VIPServer.Message.TooManyFreeServersOnGame" else nil,
		PurchaseErrorVIPServerTooManyTotalActiveFreeServersText = if FFlagLuaAppsEnablePromptVIPServerPurchase then "Feature.VIPServer.Message.TooManyTotalActiveFreeServers" else nil,
		DevProductPendingProductsLimitExceededTitleText = if FFlagEnableDevProductPendingProductsLimitExceededInUnifiedPurchase then "Purchasing.PurchaseDialog.Heading.PendingDeveloperProductLimitReached" else nil,
		DevProductPendingProductsLimitExceededMessageText = if FFlagEnableDevProductPendingProductsLimitExceededInUnifiedPurchase then "Purchasing.PurchaseDialog.Message.PendingDeveloperProductLimitReached" else nil,
		MultiItemPurchaseCompleteBody = "IAPExperience.PurchasePrompt.Body.PurchaseItemsSuccess"
	}
	AddEconomicRestrictionKeysToLocalizationFunction(PurchaseInfo)
	local UseLocalizationResult = UseLocalizationFunction(PurchaseInfo)
	local UseMemoResult = UseMemoFunction(function()
		-- upvalues: getModalContent (upval), UseLocalizationResult (copy), p1 (copy)
		return (getModalContent(UseLocalizationResult, p1))
	end, { p1 })
	UseEffectFunction(function()
		-- upvalues: LogProductPurchasePromptCounterModule (upval), p1 (copy), PurchaseErrorModule (upval), Default (upval), UniversalEconomicRestrictionsCounter (upval), EconomicRestrictionsSurface (upval)
		LogProductPurchasePromptCounterModule(p1.promptState, p1.purchaseError, p1.surface, p1.productType)
		
		if p1.purchaseError == PurchaseErrorModule.EconomicRestriction then
			Default:logRobloxTelemetryCounter(UniversalEconomicRestrictionsCounter, 1, {
				surface = EconomicRestrictionsSurface.InExperience,
				failureReason = tostring(p1.economicRestrictionError.violationType)
			})
		end
	end, { p1.purchaseError })
	
	if not p1.useUnifiedPurchaseCompletionModal then
		return ReactModule.createElement(InteractiveAlert, {
			screenSize = p1.screenSize,
			title = UseMemoResult.titleText,
			titleIcon = p1.titleIcon,
			bodyText = UseMemoResult.messageText,
			buttonStackInfo = { buttons = getButtonStackInfo(p1, UseLocalizationResult) }
		})
	end
	local LaunchAfterPurchaseButtonPressed = p1.launchAfterPurchaseButtonPressed
	local IsPromptStateMatch: boolean = LaunchAfterPurchaseButtonPressed ~= nil and p1.promptState == PromptStateModule.PurchaseComplete
	local Buttons = {
		text = UseLocalizationResult.OkButtonText,
		onActivated = if LaunchAfterPurchaseButtonPressed == nil or p1.promptState ~= PromptStateModule.PurchaseComplete then p1.confirmButtonPressed else LaunchAfterPurchaseButtonPressed,
		onClose = p1.cancelButtonPressed,
		onShown = if IsPromptStateMatch then p1.launchAfterPurchaseButtonShown else nil
	}
	
	if FFlagAddCenterDialogForUnifiedPurchaseModal and AppContextModule.get() == AppContextModule.Enum.IN_APP then
		return ReactModule.createElement(UnifiedPurchaseCompletionModalV2, {
			title = UseMemoResult.titleText,
			isError = p1.promptState ~= PromptStateModule.PurchaseComplete,
			bodyText = UseMemoResult.messageText,
			buttons = Buttons,
			enableLaunchAfterPurchase = IsPromptStateMatch
		})
	else
		return ReactModule.createElement(UnifiedPurchaseCompletionModal, {
			title = UseMemoResult.titleText,
			isError = p1.promptState ~= PromptStateModule.PurchaseComplete,
			bodyText = UseMemoResult.messageText,
			buttons = Buttons,
			enableLaunchAfterPurchase = IsPromptStateMatch
		})
	end
end

return function(p1)
	-- upvalues: ReactModule (copy), LocalizationProvider (copy), Localization (copy), LocalizationService (copy), ProductPurchasePrompt (copy)
	return ReactModule.createElement(LocalizationProvider, {
		localization = Localization.new(LocalizationService.RobloxLocaleId)
	}, {
		ProductPurchasePrompt = ReactModule.createElement(ProductPurchasePrompt, p1)
	})
end