-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.9ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local LocalizationService = game:GetService("LocalizationService")
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local NumberLocalization = require(Parent.Localization).NumberLocalization
local AvatarSaveContext = require(Parent.AvatarExperienceSave).Context.AvatarSaveContext
local GetIsInsufficientRobuxErrorFunction = require(Parent.AvatarExperienceCommon).Utils.getIsInsufficientRobuxError
local SetCurrentToastMessageFunction = require(Parent.ToastRodux).Actions.SetCurrentToastMessage
local RobloxAppHooksModule = require(Parent.RobloxAppHooks)
local MarketplaceUnifiedAction = require(Parent.AvatarExperienceAnalytics).UnifiedEventLogEnums.MarketplaceUnifiedAction
local EnumsModule = require(ProfilePlatform.Common.Enums)
local PurchaseBulkItemsModule = require(ProfilePlatform.Networking.PurchaseBulkItems)
local EventNamesModule = require(ProfilePlatform.Analytics.EventNames)
local UseProfileAnalyticsContextModule = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local UseProfileWrapperContextModule = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local HandlePurchaseItemsSuccessModule = require(script.Parent.HandlePurchaseItemsSuccess)
local SendProfilePurchaseEventsModule = require(ProfilePlatform.Analytics.sendProfilePurchaseEvents)
local FFlagProfileUnifiedPurchaseLoggingModule = require(ProfilePlatform.Flags.FFlagProfileUnifiedPurchaseLogging)
local FFlagSocialEnableProfileInspectAndBuyAnalytics = require(Parent.SharedFlags).FFlagSocialEnableProfileInspectAndBuyAnalytics
local FFlagSocialEnableProfileInspectAndBuyConsoleFocusNav = require(Parent.SharedFlags).FFlagSocialEnableProfileInspectAndBuyConsoleFocusNav
local FFlagProfileInspectAndBuyAutoFocusModule = require(ProfilePlatform.Flags.FFlagProfileInspectAndBuyAutoFocus)
local FFlagProfileInspectAvatarSpin = require(Parent.SharedFlags).FFlagProfileInspectAvatarSpin
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local AppFocusRoot = FocusNavigationUtilsModule.AppFocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtilsModule.FocusNavigationEventNameEnum
local InputHandlersModule = require(Parent.InputHandlers)
local View = FoundationModule.View
local Text = FoundationModule.Text
local Checkbox = FoundationModule.Checkbox
local Dialog = FoundationModule.Dialog
local InputSize = FoundationModule.Enums.InputSize
local DialogSize = FoundationModule.Enums.DialogSize
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local Orientation = FoundationModule.Enums.Orientation
local IconName = FoundationModule.Enums.IconName
local GetIconRichTextFunction = FoundationModule.Utility.getIconRichText

return function(p1)
	-- upvalues: UseNavigationFunction (copy), UseProfileAnalyticsContextModule (copy), UseDispatchFunction (copy), UseProfileWrapperContextModule (copy), ReactModule (copy), AvatarSaveContext (copy), FFlagProfileUnifiedPurchaseLoggingModule (copy), FFlagProfileInspectAvatarSpin (copy), RobloxAppHooksModule (copy), EnumsModule (copy), UseLocalizationFunction (copy), FFlagSocialEnableProfileInspectAndBuyAnalytics (copy), EventNamesModule (copy), SendProfilePurchaseEventsModule (copy), MarketplaceUnifiedAction (copy), PurchaseBulkItemsModule (copy), HandlePurchaseItemsSuccessModule (copy), GetIsInsufficientRobuxErrorFunction (copy), SetCurrentToastMessageFunction (copy), NumberLocalization (copy), LocalizationService (copy), GetIconRichTextFunction (copy), IconName (copy), View (copy), Text (copy), FFlagSocialEnableProfileInspectAndBuyConsoleFocusNav (copy), InputHandlersModule (copy), FFlagProfileInspectAndBuyAutoFocusModule (copy), ReactFocusNavigationModule (copy), Dialog (copy), DialogSize (copy), Checkbox (copy), InputSize (copy), Orientation (copy), ButtonVariant (copy), AppFocusRoot (copy), FocusNavigableSurfaceIdentifierEnum (copy), FocusNavigationEventNameEnum (copy)
	local UseNavigationResult = UseNavigationFunction()
	local UseProfileAnalyticsContextModuleResult = UseProfileAnalyticsContextModule()
	local UseDispatchResult = UseDispatchFunction()
	local UseProfileWrapperContextModuleResult = UseProfileWrapperContextModule()
	local UseContextResult = ReactModule.useContext(AvatarSaveContext)
	local Params = p1.navigation.state.params or {}
	local TotalPrice = Params.totalPrice or 0
	local PurchasableLineItems = Params.purchasableLineItems or {}
	local PurchasedItems = if FFlagProfileUnifiedPurchaseLoggingModule then Params.purchasedItems else nil
	local UserId = Params.userId or ""
	local PurchasedWearIds = Params.purchasedWearIds or {}
	local OwnedAssetIds = Params.ownedAssetIds or {}
	local WearTypeMap = Params.wearTypeMap or {}
	local Source = if FFlagProfileInspectAvatarSpin then Params.source else nil
	local UseLocalRobuxBalanceResult = RobloxAppHooksModule.useLocalRobuxBalance()
	local RobuxBalance = if UseLocalRobuxBalanceResult == nil then Params.robuxBalance or 0 else UseLocalRobuxBalanceResult
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseNavigationResult (copy), EnumsModule (upval), TotalPrice (copy), RobuxBalance (copy)
		UseNavigationResult.navigate(EnumsModule.Screens.InsufficientRobuxDialog, { totalPrice = TotalPrice, robuxBalance = RobuxBalance })
	end, { UseNavigationResult, TotalPrice, RobuxBalance })
	local UseLocalizationResult = UseLocalizationFunction({
		buyTitle = "IAPExperience.PurchasePrompt.Header.BuyAvatar",
		buyAction = "IAPExperience.PurchasePrompt.Action.Buy",
		totalPrice = "IAPExperience.PurchasePrompt.Label.TotalPriceV2",
		wearAfterPurchase = "Feature.Catalog.Label.WearAvatarAfterPurchase",
		purchasePartialFailure = "Feature.Avatar.Heading.LooksPurchasePartialSuccess",
		purchaseFailed = "CoreScripts.PurchasePrompt.PurchaseFailed.UnknownFailureNoItemName",
		purchaseSuccessSingular = {
			"Feature.Avatar.Message.LooksPurchaseSuccessSingular",
			numItems = 1
		},
		purchaseSuccessPlural = {
			"Feature.Avatar.Message.LooksPurchaseSuccessPlural",
			numItems = #PurchasableLineItems
		}
	})
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseLocalizationResult (copy)
		return {
			purchaseSuccessSingular = UseLocalizationResult.purchaseSuccessSingular,
			purchaseSuccessPlural = UseLocalizationResult.purchaseSuccessPlural,
			purchasePartialFailure = UseLocalizationResult.purchasePartialFailure
		}
	end, {
		UseLocalizationResult.purchaseSuccessSingular,
		UseLocalizationResult.purchaseSuccessPlural,
		UseLocalizationResult.purchasePartialFailure
	})
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(true)
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult (copy), UseNavigationResult (copy)
		if not UseStateResult then
			UseNavigationResult.goBack()
		end
	end, { UseStateResult, UseNavigationResult })
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult (copy), PurchasableLineItems (copy), UseStateResult2 (copy), FFlagSocialEnableProfileInspectAndBuyAnalytics (upval), UseProfileAnalyticsContextModuleResult (copy), EventNamesModule (upval), UseProfileWrapperContextModuleResult (copy), Source (copy), FFlagProfileUnifiedPurchaseLoggingModule (upval), SendProfilePurchaseEventsModule (upval), MarketplaceUnifiedAction (upval), PurchasedItems (copy), PurchaseBulkItemsModule (upval), UserId (copy), HandlePurchaseItemsSuccessModule (upval), UseStateResult1 (copy), PurchasedWearIds (copy), OwnedAssetIds (copy), WearTypeMap (copy), UseContextResult (copy), UseDispatchResult (copy), UseMemoResult (copy), UseNavigationResult (copy), GetIsInsufficientRobuxErrorFunction (upval), UseResult (copy), SetCurrentToastMessageFunction (upval), UseLocalizationResult (copy)
		if UseStateResult or #PurchasableLineItems == 0 then return end
		UseStateResult2(true)
		
		if FFlagSocialEnableProfileInspectAndBuyAnalytics then
			UseProfileAnalyticsContextModuleResult.fireAnalyticsEvent(EventNamesModule.InspectAvatarPurchaseConfirmed, {
				profileSessionId = UseProfileWrapperContextModuleResult.profileSessionId,
				source = Source
			})
		else
			UseProfileAnalyticsContextModuleResult.fireAnalyticsEvent(EventNamesModule.CatalogItemOpened, { btnContext = "InspectAvatarBuyAll" })
		end
		if FFlagProfileUnifiedPurchaseLoggingModule then
			SendProfilePurchaseEventsModule(MarketplaceUnifiedAction.PURCHASE_ATTEMPT, PurchasedItems or {}, UseProfileWrapperContextModuleResult.profileType)
		end
		PurchaseBulkItemsModule({ userId = UserId, lineItems = PurchasableLineItems }):andThen(function(Result)
			-- upvalues: HandlePurchaseItemsSuccessModule (upval), UseStateResult1 (upval), PurchasedWearIds (upval), OwnedAssetIds (upval), WearTypeMap (upval), FFlagProfileUnifiedPurchaseLoggingModule (upval), PurchasedItems (upval), UseProfileWrapperContextModuleResult (upval), UseContextResult (upval), UseDispatchResult (upval), UseMemoResult (upval), UseNavigationResult (upval)
			HandlePurchaseItemsSuccessModule({
				result = Result,
				isWearAfterPurchaseChecked = UseStateResult1,
				purchasedWearIds = PurchasedWearIds,
				ownedAssetIds = OwnedAssetIds,
				wearTypeMap = WearTypeMap,
				purchasedItems = if FFlagProfileUnifiedPurchaseLoggingModule then PurchasedItems else nil,
				profileWrapperContext = UseProfileWrapperContextModuleResult,
				avatarSaveContext = UseContextResult,
				dispatch = UseDispatchResult,
				localized = UseMemoResult
			})
			UseNavigationResult.goBack()
		end):catch(function(Err)
			-- upvalues: GetIsInsufficientRobuxErrorFunction (upval), UseResult (upval), UseDispatchResult (upval), SetCurrentToastMessageFunction (upval), UseLocalizationResult (upval), UseNavigationResult (upval)
			if GetIsInsufficientRobuxErrorFunction(Err) then
				UseResult()
			else
				UseDispatchResult(SetCurrentToastMessageFunction({
					isLocalized = true,
					toastType = "PurchaseMessage",
					toastMessage = UseLocalizationResult.purchaseFailed
				}))
				UseNavigationResult.goBack()
			end
		end):finally(function()
			-- upvalues: UseStateResult2 (upval)
			UseStateResult2(false)
		end)
	end, {
		UseStateResult, PurchasableLineItems, UserId, PurchasedWearIds, OwnedAssetIds,
		WearTypeMap, UseStateResult1, UseProfileAnalyticsContextModuleResult,
		UseNavigationResult, UseDispatchResult, UseMemoResult,
		UseProfileWrapperContextModuleResult, UseContextResult, UseResult,
		UseLocalizationResult.purchaseFailed,
		FFlagProfileInspectAvatarSpin and Source or false,
		if FFlagProfileUnifiedPurchaseLoggingModule then PurchasedItems else nil
	})
	local UseMemoResult1 = ReactModule.useMemo(function(): string
		-- upvalues: NumberLocalization (upval), TotalPrice (copy), LocalizationService (upval), GetIconRichTextFunction (upval), IconName (upval)
		local LocalizeResult = NumberLocalization.localize(TotalPrice, LocalizationService.RobloxLocaleId)
		
		return `{GetIconRichTextFunction(IconName.Robux)} {LocalizeResult}`
	end, { TotalPrice, LocalizationService.RobloxLocaleId })
	local Element = ReactModule.createElement(View, {
		LayoutOrder = 1,
		tag = "size-full-1300 padding-left-xxsmall padding-right-xxsmall padding-top-small padding-bottom-large"
	}, {
		BorderContainer = ReactModule.createElement(View, {
			tag = "auto-xy align-y-center align-x-center radius-medium padding-x-large row stroke-default padding-y-xsmall"
		}, {
			LeftSide = ReactModule.createElement(View, {
				LayoutOrder = 1,
				tag = "row align-y-center gap-small padding-y-xsmall",
				Size = UDim2.new(0.5, 0, 1, 0)
			}, {
				Label = ReactModule.createElement(Text, {
					LayoutOrder = 1,
					tag = "auto-xy text-title-medium content-default text-align-x-left padding-y-xsmall",
					Text = UseLocalizationResult.totalPrice
				})
			}),
			RightSide = ReactModule.createElement(View, {
				LayoutOrder = 2,
				tag = "row align-y-center align-x-right gap-large padding-y-xsmall",
				Size = UDim2.new(0.5, 0, 1, 0)
			}, {
				Price = ReactModule.createElement(Text, {
					LayoutOrder = 1,
					tag = "auto-xy text-title-medium content-emphasis text-align-x-right padding-y-xsmall",
					RichText = true,
					Text = UseMemoResult1
				})
			})
		})
	})
	local UseMemoResult2 = if FFlagSocialEnableProfileInspectAndBuyConsoleFocusNav then ReactModule.useMemo(function()
		-- upvalues: InputHandlersModule (upval), UseResult1 (copy)
		return InputHandlersModule.onRelease(function(p2)
			-- upvalues: UseResult1 (upval)
			p2:cancel()
			UseResult1()
		end)
	end, { UseResult1 }) else nil
	local v1 = nil
	local v2 = nil
	
	if FFlagProfileInspectAndBuyAutoFocusModule then
		v1, v65 = ReactFocusNavigationModule.useDefaultFocusBehavior()
	end
	local Element1 = ReactModule.createElement(Dialog.Root, {
		size = DialogSize.Small,
		onClose = UseResult1,
		ref = if FFlagProfileInspectAndBuyAutoFocusModule then v2 else nil,
		hasBackdrop = if FFlagSocialEnableProfileInspectAndBuyConsoleFocusNav then true else nil
	}, {
		DialogTitle = ReactModule.createElement(Dialog.Title, { LayoutOrder = 1, text = UseLocalizationResult.buyTitle }),
		DialogContent = ReactModule.createElement(Dialog.Content, { LayoutOrder = 2 }, {
			Body = ReactModule.createElement(View, { tag = "col gap-medium auto-y size-full-0 align-x-left" }, {
				PriceTotal = Element,
				WearCheckbox = ReactModule.createElement(Checkbox, {
					LayoutOrder = 2,
					label = UseLocalizationResult.wearAfterPurchase,
					size = InputSize.XSmall,
					isChecked = UseStateResult1,
					onActivated = function()
						-- upvalues: UseStateResult2_1 (copy), UseStateResult1 (copy)
						UseStateResult2_1(not UseStateResult1)
					end,
					isDisabled = UseStateResult
				})
			})
		}),
		DialogActions = ReactModule.createElement(Dialog.Actions, {
			LayoutOrder = 3,
			orientation = Orientation.Horizontal,
			actions = {
				{
					text = UseLocalizationResult.buyAction,
					variant = ButtonVariant.Emphasis,
					onActivated = UseResult2,
					ref = if FFlagProfileInspectAndBuyAutoFocusModule then v1 else nil
				}
			}
		})
	})
	
	if FFlagSocialEnableProfileInspectAndBuyConsoleFocusNav then
		return ReactModule.createElement(AppFocusRoot, {
			isAutoFocusRoot = true,
			isIsolated = true,
			surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
			customEventHandlers = {
				[FocusNavigationEventNameEnum.NavigateBack] = { handler = UseMemoResult2 }
			}
		}, { Dialog = Element1 })
	else
		return Element1
	end
end