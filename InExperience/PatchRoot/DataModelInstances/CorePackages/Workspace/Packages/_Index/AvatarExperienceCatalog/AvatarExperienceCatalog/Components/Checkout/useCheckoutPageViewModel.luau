-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 45.0ms ]]

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local NotificationService = game:GetService("NotificationService")
local Parent = AvatarExperienceCatalog.Parent
local ReactModule = require(Parent.React)
local PromiseModule = require(Parent.Promise)
local TutilsModule = require(Parent.tutils)
local MutedErrorFunction = require(Parent.Loggers).mutedError
local _ = require(Parent.Http)
local RoactUtilsModule = require(Parent.RoactUtils)
local SignalsReactModule = require(Parent.SignalsReact)
local AvatarExperienceNavigationModule = require(Parent.AvatarExperienceNavigation)
local AvatarExperienceCommonModule = require(Parent.AvatarExperienceCommon)
local ToastRoduxModule = require(Parent.ToastRodux)
local RobloxSubscriptionPurchaseAppModule = require(Parent.RobloxSubscriptionPurchaseApp)
local CryoModule = require(Parent.Cryo)
local SharedFlagsModule = require(Parent.SharedFlags)
local RobloxEventReceiver = require(Parent.RealtimeDelivery).RobloxEventReceiver
local _ = require(AvatarExperienceCatalog.Components.Checkout.CheckoutPage)
local GetDeselectedItemPositionModule = require(AvatarExperienceCatalog.Components.Checkout.getDeselectedItemPosition)
local PurchaseItemsSuccessThunkModule = require(AvatarExperienceCatalog.State.Thunks.PurchaseItemsSuccessThunk)
local SaveAsAvatarThunkModule = require(AvatarExperienceCatalog.State.Thunks.SaveAsAvatarThunk)
local SaveAsMakeupLookThunkModule = require(AvatarExperienceCatalog.State.Thunks.SaveAsMakeupLookThunk)
local SetCurrentToastMessageFunction = ToastRoduxModule.Actions.SetCurrentToastMessage
local SetSelectedTimedOptionModule = require(AvatarExperienceCatalog.State.Actions.SetSelectedTimedOption)
local CloseCentralOverlayFunction = require(Parent.CentralOverlay).Thunks.CloseCentralOverlay
local Constants = AvatarExperienceCommonModule.Constants
local AvatarScreen = AvatarExperienceNavigationModule.Enums.AvatarScreen
local ToastType = ToastRoduxModule.Enums.ToastType
local AvatarScreenProperties = AvatarExperienceNavigationModule.AvatarRoute.AvatarScreenProperties
local DiscountTypeEnum = AvatarExperienceCommonModule.Enums.DiscountTypeEnum
local PurchaseItemsModule = require(AvatarExperienceCatalog.Requests.PurchaseItems)
local GetRobloxSubscriptionProductsFunction = RobloxSubscriptionPurchaseAppModule.Network.getRobloxSubscriptionProducts
local AvatarLastEquippedStateStore = AvatarExperienceCommonModule.Stores.AvatarLastEquippedStateStore.avatarLastEquippedStateStore
local MapPurchaseItemsResponseModule = require(AvatarExperienceCatalog.Requests.PurchaseItems.mapPurchaseItemsResponse)
local GetEquippableAssetsFromTryOnItemsModule = require(AvatarExperienceCatalog.Utils.TryOns.getEquippableAssetsFromTryOnItems)
local GetTryOnItemsContainsOnlyMakeupTypesModule = require(AvatarExperienceCatalog.Utils.TryOns.getTryOnItemsContainsOnlyMakeupTypes)
local GetTryOnItemReducerKeyFunction = AvatarExperienceCommonModule.Utils.getTryOnItemReducerKey
local _ = require(AvatarExperienceCatalog.Stores.createAXShoppingCartStore)
local GetIsInsufficientRobuxErrorFunction = AvatarExperienceCommonModule.Utils.getIsInsufficientRobuxError
local UseAXCatalogStoreContextModule = require(AvatarExperienceCatalog.Context.useAXCatalogStoreContext)
local UseOffersCartPricingCalculationsForCartItemsModule = require(AvatarExperienceCatalog.Hooks.useOffersCartPricingCalculationsForCartItems)
local UseSignalStateFunction = SignalsReactModule.useSignalState
local UseNetworkingFunction = AvatarExperienceCommonModule.Hooks.useNetworking
local UseAvatarRouteFunction = AvatarExperienceNavigationModule.AvatarRoute.Hooks.useAvatarRoute
local UseSelectorFunction = RoactUtilsModule.Hooks.RoactRodux.useSelector
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local UseAppPolicyFunction = require(Parent.UniversalAppPolicy).useAppPolicy
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local UseNavigationFocusFunction = require(Parent.Navigation).useNavigationFocus
local UseSaveOptionsStoredValuesModule = require(AvatarExperienceCatalog.Hooks.useSaveOptionsStoredValues)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local LocalizationRoactContext = require(Parent.Localization).LocalizationRoactContext
local AvatarExperienceAnalyticsModule = require(Parent.AvatarExperienceAnalytics)
local SendPartialUnifiedEventForDeferredActionFunction = AvatarExperienceAnalyticsModule.sendPartialUnifiedEventForDeferredAction
local GetUnifiedLoggingSurfaceFunction = AvatarExperienceAnalyticsModule.Utils.getUnifiedLoggingSurface
local GetMarketplaceUnifiedAssetTypeFunction = AvatarExperienceAnalyticsModule.Utils.getMarketplaceUnifiedAssetType
local GetMarketplaceUnifiedBundleTypeFunction = AvatarExperienceAnalyticsModule.Utils.getMarketplaceUnifiedBundleType
local SendUnifiedEventsForMultiItemShoppingFunction = AvatarExperienceAnalyticsModule.sendUnifiedEventsForMultiItemShopping
local GetUnifiedEventsForMISFunction = AvatarExperienceAnalyticsModule.Utils.getUnifiedEventsForMIS
local UnifiedEventLogEnums = AvatarExperienceAnalyticsModule.UnifiedEventLogEnums
local UnifiedSelectionListStore = AvatarExperienceAnalyticsModule.Store.UnifiedSelectionListStore
local CartIdService = AvatarExperienceAnalyticsModule.Lib.CartIdService
local AvatarExperienceFlagsModule = require(Parent.AvatarExperienceFlags)
local FFlagAXDurablesForMIS = AvatarExperienceFlagsModule.FFlagAXDurablesForMIS
local FFlagAXMISWithBlackbird = SharedFlagsModule.FFlagAXMISWithBlackbird
local FFlagAXMISWithOffers = AvatarExperienceFlagsModule.FFlagAXMISWithOffers
local FFlagAXEnableExpiredUserLookCheckout = AvatarExperienceFlagsModule.FFlagAXEnableExpiredUserLookCheckout
local FFlagAXCatalogMakeupSupport = AvatarExperienceFlagsModule.FFlagAXCatalogMakeupSupport
local FFlagAXRevertEquippedAssetsAfterLayeringTryOnMakeup = AvatarExperienceFlagsModule.FFlagAXRevertEquippedAssetsAfterLayeringTryOnMakeup
local FFlagAXMISEnableMultiShoppingUnifiedEvents = AvatarExperienceFlagsModule.FFlagAXMISEnableMultiShoppingUnifiedEvents
local FFlagAXUnifiedEventStrictPayloads = AvatarExperienceFlagsModule.FFlagAXUnifiedEventStrictPayloads
local FFlagAXMISSaveWearFix = AvatarExperienceFlagsModule.FFlagAXMISSaveWearFix
local FIntBlackbirdUpsellMinPriceForDiscountInclusive = SharedFlagsModule.FIntBlackbirdUpsellMinPriceForDiscountInclusive
local FIntBlackbirdUpsellMaxPriceForDiscountInclusive = SharedFlagsModule.FIntBlackbirdUpsellMaxPriceForDiscountInclusive
local ReportBackgroundUserActionCounter = AvatarExperienceAnalyticsModule.reportBackgroundUserActionCounter
local AXFixSelectUserRobloxSubscriptionNil = game:DefineFastFlag("AXFixSelectUserRobloxSubscriptionNil", false)

local function selectTryOnLookId(p1)
	return p1.AvatarExperience.AvatarScene.OutfitTryOn.LookId
end

local v1 = if FFlagAXCatalogMakeupSupport then function(p1)
	return p1.AvatarExperience.AvatarScene.OutfitTryOn.MakeupLookId
end else nil
local v2: ((any) -> any)? = nil
local v3: ((any) -> any)? = nil

if FFlagAXMISEnableMultiShoppingUnifiedEvents then
	v2 = function(p1)
		return p1.AvatarExperience.AvatarScene.OutfitTryOn.LookAnalyticsInfo
	end
	
	v3 = function(p1)
		return p1.AvatarExperience.AvatarScene.OutfitTryOn.MakeupLookAnalyticsInfo
	end
end
local function selectAvatarSceneLooks(p1)
	return p1.AvatarExperience.AvatarScene.Looks
end

local function selectScreenSize(p1)
	return p1.ScreenSize
end

local function selectTryOnItems(p1)
	return p1.AvatarExperience.AvatarScene.OutfitTryOn.TryOnItems
end

local function selectTryOnBodyColor3s(p1)
	return p1.AvatarExperience.AvatarScene.OutfitTryOn.BodyColor3s
end

local function selectTryOnBodyScales(p1)
	return p1.AvatarExperience.AvatarScene.OutfitTryOn.Scale
end

local function selectTryOnBodyPartColorRangeIds(p1)
	return p1.AvatarExperience.AvatarScene.OutfitTryOn.BodyPartColorRangeIds
end

local function selectAssetInfos(p1) --[[ Line: 148 | Recovered 1 call inlined by the compiler ]]
	return p1.AvatarExperience.Common.AssetInfos or {}
end

local function selectBundleInfos(p1) --[[ Line: 152 | Recovered 1 call inlined by the compiler ]]
	return p1.AvatarExperience.Common.BundleInfos or {}
end

local function selectCollectibles(p1) --[[ Line: 156 | Recovered 1 call inlined by the compiler ]]
	return p1.AvatarExperience.Common.Collectibles or {}
end

local function selectLocalUserId(p1)
	return p1.LocalUserId
end

local function selectShouldTryOnWithoutEquippedItems(p1)
	return p1.AvatarExperience.AvatarScene.OutfitTryOn.ShouldTryOnWithoutEquippedItems
end

local function selectUserRobux(p1)
	local LocalUserId = p1.LocalUserId
	
	return if LocalUserId and p1.UserRobux then p1.UserRobux[LocalUserId] else nil
end

local function v71(p1)
	-- upvalues: AXFixSelectUserRobloxSubscriptionNil (copy)
	local LocalUserId = p1.LocalUserId
	
	return if LocalUserId and p1.Users and (not AXFixSelectUserRobloxSubscriptionNil or p1.Users[LocalUserId]) then p1.Users[LocalUserId].hasRobloxSubscription else false
end

local function selectItemInfoForTryOnItems(p1)
	-- upvalues: Constants (copy), FFlagAXDurablesForMIS (copy), selectAssetInfos (copy), selectBundleInfos (copy), selectCollectibles (copy)
	local SelectAssetInfosResult = selectAssetInfos(p1)
	local SelectBundleInfosResult = selectBundleInfos(p1)
	local SelectCollectiblesResult = selectCollectibles(p1)
	local List = {}
	
	for _, TryOnItem in p1.AvatarExperience.AvatarScene.OutfitTryOn.TryOnItems do
		if TryOnItem.itemId == Constants.AVATAR_BLOCKY_DEFAULT_BUNDLE_ID then
			table.insert(List, {
				itemId = TryOnItem.itemId,
				itemType = TryOnItem.itemType,
				itemData = TryOnItem.itemData,
				collectibleItemId = TryOnItem.itemId,
				ordering = TryOnItem.itemRecency
			})
		else
			local SelectAssetInfosResultEntry = if TryOnItem.itemType == Enum.AvatarItemType.Asset.Name then SelectAssetInfosResult[TryOnItem.itemId] else SelectBundleInfosResult[TryOnItem.itemId]
			local CollectibleItemId = if SelectAssetInfosResultEntry then SelectAssetInfosResultEntry.collectibleItemId else nil
			local CollectiblesItem = if CollectibleItemId and SelectCollectiblesResult.CollectiblesItemInfo then SelectCollectiblesResult.CollectiblesItemInfo[CollectibleItemId] else nil
			
			if SelectAssetInfosResultEntry and CollectibleItemId and CollectiblesItem then
				table.insert(List, {
					itemId = TryOnItem.itemId,
					itemType = TryOnItem.itemType,
					itemData = SelectAssetInfosResultEntry,
					collectibleItemId = CollectibleItemId,
					ordering = TryOnItem.itemRecency,
					collectibleItemInfo = CollectiblesItem,
					resellableInstances = if SelectCollectiblesResult.CollectiblesResellableInstances then SelectCollectiblesResult.CollectiblesResellableInstances[CollectibleItemId] else nil,
					selectedTimedOptionIndex = if FFlagAXDurablesForMIS then TryOnItem.selectedTimedOptionIndex else nil
				})
			end
		end
	end
	return List
end

local function v73(JoinResults, DiscountedItemsFromOffers)
	local List = {}
	
	for _, JoinResult in JoinResults do
		local Copy = table.clone(JoinResult)
		
		if DiscountedItemsFromOffers[Copy.collectibleItemId] then
			Copy.discountInformation = DiscountedItemsFromOffers[Copy.collectibleItemId].discountInformation or {}
			Copy.priceInRobuxDiscountedByOffers = DiscountedItemsFromOffers[Copy.collectibleItemId].priceInRobux
			Copy.offerApplied = #DiscountedItemsFromOffers[Copy.collectibleItemId].offerIdsApplied > 0
		end
		table.insert(List, Copy)
	end
	return List
end

return function(p2)
	-- upvalues: Parent (copy), UseAXCatalogStoreContextModule (copy), UseNavigationFunction (copy), UseAvatarRouteFunction (copy), UseNetworkingFunction (copy), UseDispatchFunction (copy), FFlagAXMISWithOffers (copy), UseSaveOptionsStoredValuesModule (copy), UseSignalStateFunction (copy), FFlagAXUnifiedEventStrictPayloads (copy), UseSelectorFunction (copy), selectScreenSize (copy), FFlagAXMISWithBlackbird (copy), ReactModule (copy), selectTryOnItems (copy), TutilsModule (copy), selectTryOnBodyColor3s (copy), selectTryOnBodyScales (copy), selectTryOnBodyPartColorRangeIds (copy), selectTryOnLookId (copy), FFlagAXCatalogMakeupSupport (copy), v1 (ref), FFlagAXMISEnableMultiShoppingUnifiedEvents (copy), v2 (ref), v3 (ref), selectAvatarSceneLooks (copy), selectItemInfoForTryOnItems (copy), selectShouldTryOnWithoutEquippedItems (copy), selectLocalUserId (copy), selectUserRobux (copy), v71 (copy), UseLocalizationFunction (copy), LocalizationRoactContext (copy), UseAppPolicyFunction (copy), UseNavigationFocusFunction (copy), FFlagAXEnableExpiredUserLookCheckout (copy), RobloxEventReceiver (copy), NotificationService (copy), AvatarScreen (copy), GetRobloxSubscriptionProductsFunction (copy), MutedErrorFunction (copy), UseOffersCartPricingCalculationsForCartItemsModule (copy), CryoModule (copy), Constants (copy), ReportBackgroundUserActionCounter (copy), UnifiedEventLogEnums (copy), GetDeselectedItemPositionModule (copy), UnifiedSelectionListStore (copy), CartIdService (copy), GetMarketplaceUnifiedAssetTypeFunction (copy), GetMarketplaceUnifiedBundleTypeFunction (copy), SendPartialUnifiedEventForDeferredActionFunction (copy), GetUnifiedLoggingSurfaceFunction (copy), FFlagAXDurablesForMIS (copy), SetSelectedTimedOptionModule (copy), v73 (copy), FIntBlackbirdUpsellMinPriceForDiscountInclusive (copy), FIntBlackbirdUpsellMaxPriceForDiscountInclusive (copy), ToastType (copy), SetCurrentToastMessageFunction (copy), GetTryOnItemsContainsOnlyMakeupTypesModule (copy), FFlagAXMISSaveWearFix (copy), SaveAsMakeupLookThunkModule (copy), SaveAsAvatarThunkModule (copy), GetTryOnItemReducerKeyFunction (copy), FFlagAXRevertEquippedAssetsAfterLayeringTryOnMakeup (copy), AvatarLastEquippedStateStore (copy), GetEquippableAssetsFromTryOnItemsModule (copy), PurchaseItemsSuccessThunkModule (copy), DiscountTypeEnum (copy), CloseCentralOverlayFunction (copy), PromiseModule (copy), AvatarScreenProperties (copy), GetUnifiedEventsForMISFunction (copy), SendUnifiedEventsForMultiItemShoppingFunction (copy), PurchaseItemsModule (copy), MapPurchaseItemsResponseModule (copy), GetIsInsufficientRobuxErrorFunction (copy)
	local PurchasePromptLiteModule = require(Parent.PurchasePromptLite)
	local ShoppingCartStore = UseAXCatalogStoreContextModule().shoppingCartStore
	local UseNavigationResult = UseNavigationFunction()
	local UseAvatarRouteResult = UseAvatarRouteFunction()
	local UseNetworkingResult = UseNetworkingFunction()
	local UseDispatchResult = UseDispatchFunction()
	local UseSaveOptionsStoredValuesModuleResult = if FFlagAXMISWithOffers then UseSaveOptionsStoredValuesModule() else nil
	local UseSignalStateResult = UseSignalStateFunction(ShoppingCartStore.getItems)
	local UseSelectorResult = if FFlagAXUnifiedEventStrictPayloads then UseSelectorFunction(selectScreenSize) else nil
	local UseSignalStateResult1 = if FFlagAXMISWithBlackbird then UseSignalStateFunction(ShoppingCartStore.getDiscounts) else nil
	local UseSignalStateResult2 = UseSignalStateFunction(ShoppingCartStore.getCanPurchase)
	local UseSignalStateResult3 = UseSignalStateFunction(ShoppingCartStore.getPurchasableItemsTotalPriceInRobux)
	local UseSignalStateResult4 = UseSignalStateFunction(ShoppingCartStore.getPurchasableItemsTotalOriginalPriceInRobux)
	local UseSignalStateResult5 = UseSignalStateFunction(ShoppingCartStore.getErroredItemCount)
	local IsSaveOptionsOpen = nil
	local Callback2 = nil
	
	if FFlagAXMISWithOffers then
		IsSaveOptionsOpen, Callback2 = ReactModule.useState(false)
	end
	local UseStateResult, UseStateResult2 = ReactModule.useState(not FFlagAXMISWithOffers or not UseSaveOptionsStoredValuesModuleResult or UseSaveOptionsStoredValuesModuleResult.getWearAfterPurchase())
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(if FFlagAXMISWithOffers and UseSaveOptionsStoredValuesModuleResult then UseSaveOptionsStoredValuesModuleResult.getAddToAvatars() else false)
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(false)
	local v4 = nil
	local Callback = nil
	
	if FFlagAXMISWithBlackbird then
		v4, Callback = ReactModule.useState({})
	end
	local v5 = nil
	local Callback1 = nil
	
	if FFlagAXMISWithOffers then
		v5, Callback1 = ReactModule.useState(false)
	end
	local UseSelectorResult1 = UseSelectorFunction(selectTryOnItems, TutilsModule.deepEqual)
	local UseSelectorResult2 = UseSelectorFunction(selectTryOnBodyColor3s, TutilsModule.deepEqual)
	local UseSelectorResult3 = UseSelectorFunction(selectTryOnBodyScales, TutilsModule.deepEqual)
	local UseSelectorResult4 = UseSelectorFunction(selectTryOnBodyPartColorRangeIds, TutilsModule.deepEqual)
	local UseSelectorResult5 = UseSelectorFunction(selectTryOnLookId)
	local UseSelectorResult6 = if FFlagAXCatalogMakeupSupport then UseSelectorFunction(v1) else nil
	local UseSelectorResult7 = if FFlagAXMISEnableMultiShoppingUnifiedEvents then UseSelectorFunction(v2) else nil
	local UseSelectorResult8 = if FFlagAXMISEnableMultiShoppingUnifiedEvents then UseSelectorFunction(v3) else nil
	local UseSelectorResult9 = UseSelectorFunction(selectAvatarSceneLooks, TutilsModule.deepEqual)
	local UseSelectorResult10 = UseSelectorFunction(selectItemInfoForTryOnItems, TutilsModule.deepEqual)
	local UseSelectorResult11 = UseSelectorFunction(selectShouldTryOnWithoutEquippedItems)
	local UseSelectorResult12 = UseSelectorFunction(selectLocalUserId)
	local UseSelectorResult13 = UseSelectorFunction(selectUserRobux)
	local UseSelectorResult14 = if FFlagAXMISWithBlackbird then UseSelectorFunction(v71) else nil
	local UseLocalizationResult = UseLocalizationFunction({
		purchaseFailedTitle = "Feature.Catalog.Title.Checkout.PurchaseFailedSingular",
		purchaseFailedUnknownError = "CoreScripts.PurchasePrompt.PurchaseFailed.UnknownFailureNoItemName",
		purchaseFailedButton = "Feature.Avatar.Action.GotIt",
		characterSavedHeading = "Feature.Avatar.Heading.LooksAvatarSaved",
		characterSavedMsg = "Feature.Avatar.Message.LooksAvatarSaved",
		purchaseFailedTitlePlural = {
			"Feature.Catalog.Title.Checkout.PurchaseFailedPlural",
			count = #UseSignalStateResult
		}
	})
	local UseContextResult = ReactModule.useContext(LocalizationRoactContext)
	local UseAppPolicyResult = UseAppPolicyFunction(function(p3)
		return p3.getDisableResellingCollectiblesForCompliance()
	end)
	local UseAppPolicyResult1 = if FFlagAXMISWithBlackbird then UseAppPolicyFunction(function(p3)
		return p3.getDisableBlackbirdEntrypoints()
	end) else nil
	local UseRefResult = ReactModule.useRef(false)
	local UseNavigationFocusResult = UseNavigationFocusFunction()
	local UseRefResult1 = nil
	
	if FFlagAXEnableExpiredUserLookCheckout then
		local UseMemoResult = ReactModule.useMemo(function()
			-- upvalues: RobloxEventReceiver (upval), NotificationService (upval)
			return RobloxEventReceiver.new(NotificationService)
		end, {})
		UseRefResult1 = ReactModule.useRef(nil)
		
		if UseMemoResult ~= nil then
			UseRefResult1.current = UseMemoResult:observeEvent("AvatarAssetOwnershipNotifications", function()
				-- upvalues: FFlagAXEnableExpiredUserLookCheckout (upval), UseAvatarRouteResult (copy), AvatarScreen (upval), UseNavigationResult (copy)
				if (if FFlagAXEnableExpiredUserLookCheckout then UseAvatarRouteResult and (UseAvatarRouteResult.current and UseAvatarRouteResult.current.name) else nil) == AvatarScreen.ExpiredUserLookCheckout then
					UseNavigationResult.pop(2)
				end
			end)
		end
	end
	ReactModule.useEffect(function()
		-- upvalues: p2 (copy), UseSelectorResult13 (copy), FFlagAXMISWithBlackbird (upval), GetRobloxSubscriptionProductsFunction (upval), Callback (ref), MutedErrorFunction (upval), FFlagAXEnableExpiredUserLookCheckout (upval), UseRefResult1 (ref)
		if p2.fetchUserRobux and not UseSelectorResult13 then
			p2.fetchUserRobux()
		end
		if FFlagAXMISWithBlackbird then
			GetRobloxSubscriptionProductsFunction():andThen(function(Result)
				-- upvalues: Callback (upval)
				Callback(Result)
			end):catch(function(Err)
				-- upvalues: MutedErrorFunction (upval)
				MutedErrorFunction("CheckoutPageViewModel", "Failed to fetch Roblox subscription products: " .. tostring(Err))
			end)
		end
		return function()
			-- upvalues: FFlagAXEnableExpiredUserLookCheckout (upval), UseRefResult1 (upval)
			if FFlagAXEnableExpiredUserLookCheckout and UseRefResult1.current ~= nil then
				UseRefResult1.current:disconnect()
				UseRefResult1.current = nil
			end
		end
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: UseNavigationFocusResult (copy), UseRefResult (copy), p2 (copy)
		if UseNavigationFocusResult and UseRefResult.current and p2.fetchUserRobux then
			p2.fetchUserRobux()
			UseRefResult.current = false
		end
	end, { UseNavigationFocusResult, p2.fetchUserRobux })
	ReactModule.useLayoutEffect(function()
		-- upvalues: ShoppingCartStore (copy), UseSelectorResult10 (copy), UseAppPolicyResult (copy), FFlagAXMISWithOffers (upval), Callback1 (ref), FFlagAXEnableExpiredUserLookCheckout (upval), UseAvatarRouteResult (copy), AvatarScreen (upval), UseNavigationResult (copy)
		ShoppingCartStore.syncFromTryOns(UseSelectorResult10, UseAppPolicyResult)
		
		if FFlagAXMISWithOffers then
			Callback1(true)
		end
		local Name = if FFlagAXEnableExpiredUserLookCheckout then UseAvatarRouteResult and (UseAvatarRouteResult.current and UseAvatarRouteResult.current.name) else nil
		
		if FFlagAXEnableExpiredUserLookCheckout then
			if UseSelectorResult10 and #UseSelectorResult10 <= 0 and (Name == AvatarScreen.Checkout or Name == AvatarScreen.ExpiredUserLookCheckout) then
				UseNavigationResult.goBack()
			end
		elseif UseSelectorResult10 and #UseSelectorResult10 <= 0 then
			UseNavigationResult.goBack()
		end
	end, {
		ShoppingCartStore,
		UseSelectorResult10,
		UseAppPolicyResult,
		UseNavigationResult,
		if FFlagAXEnableExpiredUserLookCheckout then UseAvatarRouteResult else nil
	})
	local UseMemoResult1 = ReactModule.useMemo(function(): boolean
		-- upvalues: UseAvatarRouteResult (copy), FFlagAXEnableExpiredUserLookCheckout (upval), AvatarScreen (upval)
		local Name = UseAvatarRouteResult and (UseAvatarRouteResult.current and UseAvatarRouteResult.current.name)
		
		return FFlagAXEnableExpiredUserLookCheckout and Name == AvatarScreen.ExpiredUserLookCheckout or Name == AvatarScreen.Checkout
	end, { UseAvatarRouteResult })
	local UseOffersCartPricingCalculationsForCartItemsModuleResult = if FFlagAXMISWithOffers then UseOffersCartPricingCalculationsForCartItemsModule(UseSignalStateResult, UseMemoResult1, v5) else nil
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: UseSignalStateResult (copy), CryoModule (upval), Constants (upval), p2 (copy), ReportBackgroundUserActionCounter (upval), FFlagAXMISEnableMultiShoppingUnifiedEvents (upval), UnifiedEventLogEnums (upval), FFlagAXUnifiedEventStrictPayloads (upval), GetDeselectedItemPositionModule (upval), UnifiedSelectionListStore (upval), CartIdService (upval), GetMarketplaceUnifiedAssetTypeFunction (upval), GetMarketplaceUnifiedBundleTypeFunction (upval), UseSelectorResult (copy), SendPartialUnifiedEventForDeferredActionFunction (upval), GetUnifiedLoggingSurfaceFunction (upval), UseAvatarRouteResult (copy), FFlagAXDurablesForMIS (upval), ShoppingCartStore (copy), UseDispatchResult (copy), SetSelectedTimedOptionModule (upval), FFlagAXMISWithOffers (upval), UseOffersCartPricingCalculationsForCartItemsModuleResult (ref), v73 (upval)
		local JoinResults = {}
		
		for i, Value in UseSignalStateResult do
			table.insert(JoinResults, CryoModule.Dictionary.join(Value, {
				onActivated = function()
					-- upvalues: Value (copy), Constants (upval), p2 (upval)
					if Value.itemId == Constants.AVATAR_BLOCKY_DEFAULT_BUNDLE_ID then return end
					if p2.onOpenItemDetailsPage then
						p2.onOpenItemDetailsPage(Value.itemId, Value.itemType, Value.itemSubType)
					end
				end,
				onRemove = function()
					-- upvalues: p2 (upval), ReportBackgroundUserActionCounter (upval), Value (copy), FFlagAXMISEnableMultiShoppingUnifiedEvents (upval), UnifiedEventLogEnums (upval), FFlagAXUnifiedEventStrictPayloads (upval), GetDeselectedItemPositionModule (upval), UnifiedSelectionListStore (upval), CartIdService (upval), GetMarketplaceUnifiedAssetTypeFunction (upval), GetMarketplaceUnifiedBundleTypeFunction (upval), i (copy), UseSelectorResult (upval), SendPartialUnifiedEventForDeferredActionFunction (upval), GetUnifiedLoggingSurfaceFunction (upval), UseAvatarRouteResult (upval)
					if p2.onRemoveItem then
						ReportBackgroundUserActionCounter.reportIfAvatarBackgroundAsset("RemoveTryOn", Value.itemType, Value.itemSubType)
						p2.onRemoveItem(Value.itemId, Value.itemType)
						
						if FFlagAXMISEnableMultiShoppingUnifiedEvents then
							local Asset = if Value.itemType == "Asset" then UnifiedEventLogEnums.MarketplaceUnifiedItemType.ASSET elseif Value.itemType == "Bundle" then UnifiedEventLogEnums.MarketplaceUnifiedItemType.BUNDLE else nil
							local GridPositionRow = nil
							local GridPositionColumn = nil
							local ElementSizeHeight = nil
							local ElementSizeWidth = nil
							local ScreenSizeHeight = nil
							local ScreenSizeWidth = nil
							
							if FFlagAXUnifiedEventStrictPayloads then
								local DeselectedItemPositionModule = GetDeselectedItemPositionModule(UnifiedSelectionListStore.getSelectionList(), Value.itemId, Asset)
								GridPositionRow = DeselectedItemPositionModule.gridPositionRow
								GridPositionColumn = DeselectedItemPositionModule.gridPositionColumn
								ElementSizeHeight = DeselectedItemPositionModule.elementSizeHeight
								ElementSizeWidth = DeselectedItemPositionModule.elementSizeWidth
								ScreenSizeHeight = DeselectedItemPositionModule.screenSizeHeight
								ScreenSizeWidth = DeselectedItemPositionModule.screenSizeWidth
							end
							SendPartialUnifiedEventForDeferredActionFunction({
								action = UnifiedEventLogEnums.MarketplaceUnifiedAction.ITEM_DESELECTED,
								cartId = CartIdService.getCartId(),
								itemId = Value.itemId,
								itemType = if FFlagAXUnifiedEventStrictPayloads then if Value.itemType == "Asset" then UnifiedEventLogEnums.MarketplaceUnifiedItemType.ASSET else UnifiedEventLogEnums.MarketplaceUnifiedItemType.BUNDLE else Asset,
								assetType = if Value.itemType == "Asset" then if FFlagAXUnifiedEventStrictPayloads then GetMarketplaceUnifiedAssetTypeFunction(Value.itemSubType) else Value.itemSubType else nil,
								bundleType = if Value.itemType == "Asset" then nil elseif FFlagAXUnifiedEventStrictPayloads then GetMarketplaceUnifiedBundleTypeFunction(Value.itemSubType) else Value.itemSubType,
								gridPositionRow = if FFlagAXUnifiedEventStrictPayloads then GridPositionRow or i else nil,
								gridPositionColumn = if FFlagAXUnifiedEventStrictPayloads then GridPositionColumn or 1 else nil,
								elementSizeHeight = if FFlagAXUnifiedEventStrictPayloads then ElementSizeHeight else nil,
								elementSizeWidth = if FFlagAXUnifiedEventStrictPayloads then ElementSizeWidth else nil,
								screenSizeHeight = if FFlagAXUnifiedEventStrictPayloads then ScreenSizeHeight or (if UseSelectorResult then math.round(UseSelectorResult.Y) else nil) else nil,
								screenSizeWidth = if FFlagAXUnifiedEventStrictPayloads then ScreenSizeWidth or (if UseSelectorResult then math.round(UseSelectorResult.X) else nil) else nil
							}, if FFlagAXUnifiedEventStrictPayloads then {
								surface = GetUnifiedLoggingSurfaceFunction(UseAvatarRouteResult)
							} else nil)
						end
					end
				end,
				onTimedOptionPriceChanged = if FFlagAXDurablesForMIS then function(p3, Days)
					-- upvalues: ShoppingCartStore (upval), Value (copy), CryoModule (upval), UseDispatchResult (upval), SetSelectedTimedOptionModule (upval)
					if ShoppingCartStore.updateItemPrice then
						if Value.timedOptions then
							UseDispatchResult(SetSelectedTimedOptionModule({
								itemId = Value.itemId,
								itemType = Value.itemType,
								selectedTimedOptionIndex = CryoModule.List.findWhere(Value.timedOptions, function(p4): boolean
									-- upvalues: Days (copy)
									return p4.days == Days
								end) or #Value.timedOptions
							}))
						end
						ShoppingCartStore.updateItemPrice(Value.itemId, Value.itemType, p3, Days)
					end
				end else nil
			}))
		end
		if FFlagAXMISWithOffers and UseOffersCartPricingCalculationsForCartItemsModuleResult.discountedItemsFromOffers and #CryoModule.Dictionary.keys(UseOffersCartPricingCalculationsForCartItemsModuleResult.discountedItemsFromOffers) > 0 then
			JoinResults = v73(JoinResults, UseOffersCartPricingCalculationsForCartItemsModuleResult.discountedItemsFromOffers)
		end
		return JoinResults
	end, {
		UseSignalStateResult,
		if FFlagAXUnifiedEventStrictPayloads then UseSelectorResult else nil,
		if FFlagAXUnifiedEventStrictPayloads then UseAvatarRouteResult else nil,
		p2.onOpenItemDetailsPage, p2.onRemoveItem,
		if FFlagAXDurablesForMIS then ShoppingCartStore else nil,
		if FFlagAXDurablesForMIS then UseDispatchResult else nil,
		if FFlagAXMISWithOffers then UseOffersCartPricingCalculationsForCartItemsModuleResult.discountedItemsFromOffers else nil
	})
	local UseMemoResult3 = if FFlagAXEnableExpiredUserLookCheckout then ReactModule.useMemo(function(): boolean
		-- upvalues: UseAvatarRouteResult (copy), AvatarScreen (upval)
		return (UseAvatarRouteResult and (UseAvatarRouteResult.current and UseAvatarRouteResult.current.name)) == AvatarScreen.ExpiredUserLookCheckout
	end, { UseAvatarRouteResult }) else nil
	local UseMemoResult4 = if FFlagAXMISWithBlackbird then ReactModule.useMemo(function(): boolean
		-- upvalues: UseSelectorResult14 (copy), UseAppPolicyResult1 (copy), FFlagAXMISWithOffers (upval), CryoModule (upval), UseOffersCartPricingCalculationsForCartItemsModuleResult (ref), UseSignalStateResult (copy), FIntBlackbirdUpsellMinPriceForDiscountInclusive (upval), FIntBlackbirdUpsellMaxPriceForDiscountInclusive (upval)
		if not UseSelectorResult14 and not UseAppPolicyResult1 and (not FFlagAXMISWithOffers or FFlagAXMISWithOffers and #CryoModule.Dictionary.keys(UseOffersCartPricingCalculationsForCartItemsModuleResult.offersAvailable) == 0) then
			for _, Value in UseSignalStateResult do
				if FIntBlackbirdUpsellMinPriceForDiscountInclusive <= Value.priceInRobux and Value.priceInRobux <= FIntBlackbirdUpsellMaxPriceForDiscountInclusive and (not Value.isOwned or Value.isOwned and Value.expirationTime) then
					return true
				end
			end
		end
		return false
	end, {
		UseSelectorResult14,
		UseAppPolicyResult1,
		UseSignalStateResult,
		if FFlagAXMISWithOffers then UseOffersCartPricingCalculationsForCartItemsModuleResult.offersAvailable else nil
	}) else nil
	local UseResult = ReactModule.useCallback(function(p3, p4, _)
		-- upvalues: p2 (copy)
		if p2.onRemoveItem then
			p2.onRemoveItem(p3, p4)
		end
	end, {
		p2.onRemoveItem,
		UseSelectorResult1,
		UseNavigationResult
	})
	local UseResult1 = ReactModule.useCallback(function(p3, p4, p5)
		-- upvalues: p2 (copy)
		if p2.onOpenItemDetailsPage then
			p2.onOpenItemDetailsPage(p3, p4, p5)
		end
	end, { p2.onOpenItemDetailsPage })
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseNavigationResult (copy), AvatarScreen (upval)
		UseNavigationResult.navigate(AvatarScreen.CartUnavailableItemsPrompt)
	end, { UseNavigationResult })
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy), UseStateResult (copy), FFlagAXMISWithOffers (upval), UseSaveOptionsStoredValuesModuleResult (copy)
		UseStateResult2(not UseStateResult)
		
		if FFlagAXMISWithOffers and UseSaveOptionsStoredValuesModuleResult then
			UseSaveOptionsStoredValuesModuleResult.setWearAfterPurchase(not UseStateResult)
		end
	end, {
		UseStateResult,
		if FFlagAXMISWithOffers then UseSaveOptionsStoredValuesModuleResult else nil
	})
	local UseResult4 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2_1 (copy), UseStateResult1 (copy), FFlagAXMISWithOffers (upval), UseSaveOptionsStoredValuesModuleResult (copy)
		UseStateResult2_1(not UseStateResult1)
		
		if FFlagAXMISWithOffers and UseSaveOptionsStoredValuesModuleResult then
			UseSaveOptionsStoredValuesModuleResult.setAddToAvatars(not UseStateResult1)
		end
	end, {
		UseStateResult1,
		if FFlagAXMISWithOffers then UseSaveOptionsStoredValuesModuleResult else nil
	})
	local UseResult5 = if FFlagAXMISWithOffers then ReactModule.useCallback(function()
		-- upvalues: Callback2 (ref), IsSaveOptionsOpen (ref)
		Callback2(not IsSaveOptionsOpen)
	end, { IsSaveOptionsOpen }) else nil
	local UseResult6 = ReactModule.useCallback(function()
		-- upvalues: UseSignalStateResult (copy), Constants (upval), FFlagAXMISWithOffers (upval), UseOffersCartPricingCalculationsForCartItemsModuleResult (ref), FFlagAXDurablesForMIS (upval)
		local List = {}
		
		for _, Value in UseSignalStateResult do
			if Value.itemId ~= Constants.AVATAR_BLOCKY_DEFAULT_BUNDLE_ID then
				local DiscountedItemsFromOffer = if FFlagAXMISWithOffers then UseOffersCartPricingCalculationsForCartItemsModuleResult.discountedItemsFromOffers[Value.collectibleItemId] else nil
				table.insert(List, {
					agreedPriceRobux = if FFlagAXMISWithOffers and DiscountedItemsFromOffer then DiscountedItemsFromOffer.priceInRobux else Value.priceInRobux,
					collectibleProductId = Value.collectibleProductId,
					collectibleItemId = if FFlagAXMISWithOffers then Value.collectibleItemId else nil,
					rentalOption = if FFlagAXDurablesForMIS and Value.selectedTimedOptionDays and Value.selectedTimedOptionDays > 0 then { durationDays = Value.selectedTimedOptionDays } else nil,
					offerIds = if FFlagAXMISWithOffers and DiscountedItemsFromOffer then DiscountedItemsFromOffer.offerIdsApplied else nil
				})
			end
		end
		return List
	end, {
		UseSignalStateResult,
		if FFlagAXMISWithOffers then UseOffersCartPricingCalculationsForCartItemsModuleResult else nil
	})
	local UseResult7 = ReactModule.useCallback(function()
		-- upvalues: UseLocalizationResult (copy), ToastType (upval), UseDispatchResult (copy), SetCurrentToastMessageFunction (upval)
		UseDispatchResult(SetCurrentToastMessageFunction({
			isLocalized = true,
			toastMessage = UseLocalizationResult.characterSavedHeading,
			toastSubMessage = UseLocalizationResult.characterSavedMsg,
			toastType = ToastType.SuccessConfirmation
		}))
	end, { UseDispatchResult, UseLocalizationResult })
	local UseResult8 = ReactModule.useCallback(function(p3)
		-- upvalues: FFlagAXCatalogMakeupSupport (upval), GetTryOnItemsContainsOnlyMakeupTypesModule (upval), UseSelectorResult9 (copy), UseSelectorResult6 (copy), UseSelectorResult5 (copy), FFlagAXMISSaveWearFix (upval), UseDispatchResult (copy), SaveAsMakeupLookThunkModule (upval), UseNetworkingResult (copy), p2 (copy), SaveAsAvatarThunkModule (upval), UseResult7 (copy)
		if not FFlagAXCatalogMakeupSupport then
			UseDispatchResult(SaveAsAvatarThunkModule(if UseSelectorResult9 and UseSelectorResult9[UseSelectorResult5] and UseSelectorResult9[UseSelectorResult5].name then UseSelectorResult9[UseSelectorResult5].name else "Avatar", p2.getCombinedHumanoidDescriptionFromEquippedAndOutfitTryOn, p3, UseResult7))
			
			return
		end
		local TryOnItemsContainsOnlyMakeupTypesModule = GetTryOnItemsContainsOnlyMakeupTypesModule(p3)
		local Name = if UseSelectorResult9 and UseSelectorResult9[UseSelectorResult5] and UseSelectorResult9[UseSelectorResult5].name then UseSelectorResult9[UseSelectorResult5].name elseif UseSelectorResult9 and UseSelectorResult9[UseSelectorResult6] and UseSelectorResult9[UseSelectorResult6].name then UseSelectorResult9[UseSelectorResult6].name elseif TryOnItemsContainsOnlyMakeupTypesModule then "Makeup" else "Avatar"
		
		if not TryOnItemsContainsOnlyMakeupTypesModule then
			UseDispatchResult(SaveAsAvatarThunkModule(Name, p2.getCombinedHumanoidDescriptionFromEquippedAndOutfitTryOn, p3, UseResult7))
			
			return
		end
		if FFlagAXMISSaveWearFix then
			UseDispatchResult(SaveAsMakeupLookThunkModule(UseNetworkingResult, Name, p3, nil, p2.getCombinedHumanoidDescriptionFromEquippedAndOutfitTryOn))
		else
			UseDispatchResult(SaveAsMakeupLookThunkModule(UseNetworkingResult, Name, p3))
		end
	end, {
		UseDispatchResult, UseResult7,
		p2.getCombinedHumanoidDescriptionFromEquippedAndOutfitTryOn,
		UseSelectorResult9, UseSelectorResult5,
		if FFlagAXCatalogMakeupSupport then UseNetworkingResult else nil,
		if FFlagAXCatalogMakeupSupport then UseSelectorResult6 else nil
	})
	local UseResult9 = ReactModule.useCallback(function(p3, p4)
		-- upvalues: ShoppingCartStore (copy), FFlagAXMISEnableMultiShoppingUnifiedEvents (upval), UseSelectorResult9 (copy), UseSelectorResult5 (copy), UseSelectorResult6 (copy), p2 (copy), UseDispatchResult (copy), SetCurrentToastMessageFunction (upval), UseContextResult (copy), ToastType (upval), GetTryOnItemReducerKeyFunction (upval), UseStateResult1 (copy), UseResult8 (copy), FFlagAXMISSaveWearFix (upval), FFlagAXRevertEquippedAssetsAfterLayeringTryOnMakeup (upval), AvatarLastEquippedStateStore (upval), UseStateResult (copy), GetEquippableAssetsFromTryOnItemsModule (upval), PurchaseItemsSuccessThunkModule (upval), UseSelectorResult11 (copy), UseSelectorResult2 (copy), UseSelectorResult3 (copy), UseSelectorResult4 (copy)
		local UpdateCartFromPurchaseResponseResult = ShoppingCartStore.updateCartFromPurchaseResponse(p3)
		local BoughtItems = UpdateCartFromPurchaseResponseResult.boughtItems
		local EquippableItems = UpdateCartFromPurchaseResponseResult.equippableItems
		local NeedDataRefeshItems = UpdateCartFromPurchaseResponseResult.needDataRefeshItems
		local Tbl = nil
		local Tbl1 = nil
		
		if FFlagAXMISEnableMultiShoppingUnifiedEvents then
			Tbl = UseSelectorResult9[UseSelectorResult5]
			
			if Tbl ~= nil then
				Tbl = table.clone(Tbl)
				Tbl.itemId = UseSelectorResult5
			end
			Tbl1 = UseSelectorResult9[UseSelectorResult6]
			
			if Tbl1 ~= nil then
				Tbl1 = table.clone(Tbl1)
				Tbl1.itemId = UseSelectorResult6
			end
		end
		for _, NeedDataRefeshItem in NeedDataRefeshItems do
			if p2.fetchItemData then
				p2.fetchItemData(NeedDataRefeshItem.itemId, NeedDataRefeshItem.itemType)
			end
		end
		UseDispatchResult(SetCurrentToastMessageFunction({
			isLocalized = true,
			toastMessage = UseContextResult:Format("Feature.Catalog.Title.Checkout.ItemsPurchased", { count = #BoughtItems }),
			toastType = ToastType.InformationMessage
		}))
		local List = {}
		
		for _, EquippableItem in EquippableItems do
			local v6 = p4[GetTryOnItemReducerKeyFunction(EquippableItem.itemId, EquippableItem.itemType)]
			
			if v6 then
				table.insert(List, v6)
			end
		end
		if UseStateResult1 then
			UseResult8(List)
		end
		if not FFlagAXMISSaveWearFix then
			for _, EquippableItem1 in EquippableItems do
				if p2.onRemoveItem then
					p2.onRemoveItem(EquippableItem1.itemId, EquippableItem1.itemType)
				end
			end
		end
		local T = {}
		
		if not FFlagAXMISSaveWearFix and FFlagAXRevertEquippedAssetsAfterLayeringTryOnMakeup then
			AvatarLastEquippedStateStore.setShouldRevertLastEquippedState(false)
		end
		if UseStateResult then
			T = GetEquippableAssetsFromTryOnItemsModule(List)
		end
		UseDispatchResult(PurchaseItemsSuccessThunkModule(BoughtItems, T, UseSelectorResult11, UseSelectorResult2, UseSelectorResult3, UseSelectorResult4, List, p2.getBundleOutfitInfoFromProvidedTryOns, UseSelectorResult6 ~= nil, if FFlagAXMISEnableMultiShoppingUnifiedEvents then Tbl else nil, if FFlagAXMISEnableMultiShoppingUnifiedEvents then Tbl1 else nil, if FFlagAXMISSaveWearFix then p2.getCombinedHumanoidDescriptionFromEquippedAndOutfitTryOn else nil))
		
		if FFlagAXMISSaveWearFix then
			for _, EquippableItem2 in EquippableItems do
				if p2.onRemoveItem then
					p2.onRemoveItem(EquippableItem2.itemId, EquippableItem2.itemType)
				end
			end
			if FFlagAXRevertEquippedAssetsAfterLayeringTryOnMakeup then
				AvatarLastEquippedStateStore.setShouldRevertLastEquippedState(false)
			end
		end
	end, {
		UseDispatchResult, ShoppingCartStore.updateCartFromPurchaseResponse,
		UseStateResult, UseStateResult1, UseSelectorResult2, UseSelectorResult3,
		UseSelectorResult4, UseSelectorResult11, UseResult8, p2.onRemoveItem,
		p2.fetchItemData, p2.getBundleOutfitInfoFromProvidedTryOns,
		UseSelectorResult6,
		if FFlagAXMISEnableMultiShoppingUnifiedEvents then UseSelectorResult5 else nil,
		if FFlagAXMISEnableMultiShoppingUnifiedEvents then UseSelectorResult9 else nil,
		if FFlagAXMISSaveWearFix then p2.getCombinedHumanoidDescriptionFromEquippedAndOutfitTryOn else nil
	})
	local UseResult10 = if FFlagAXMISWithBlackbird then ReactModule.useCallback(function()
		-- upvalues: UseSignalStateResult1 (copy), DiscountTypeEnum (upval), UseSignalStateResult4 (copy), UseSignalStateResult3 (copy), UseOffersCartPricingCalculationsForCartItemsModuleResult (ref), UseDispatchResult (copy), PurchasePromptLiteModule (copy), CloseCentralOverlayFunction (upval), PromiseModule (upval), UseRefResult (copy)
		local v7 = nil
		
		if UseSignalStateResult1 then
			for _, Value in UseSignalStateResult1 do
				if Value.discountCampaign == DiscountTypeEnum.RobloxPlusSubscription then
					v7 = Value
					break
				end
			end
		end
		local List = {}
		
		if v7 then
			table.insert(List, 1, {
				Type = DiscountTypeEnum.RobloxPlusSubscription,
				AmountInRobux = UseSignalStateResult4 - UseSignalStateResult3,
				Percent = v7.robuxDiscountPercentage
			})
		end
		if UseOffersCartPricingCalculationsForCartItemsModuleResult.discountSummaryEntriesFromOffers then
			for _, DiscountSummaryEntriesFromOffer in UseOffersCartPricingCalculationsForCartItemsModuleResult.discountSummaryEntriesFromOffers do
				table.insert(List, {
					Type = DiscountSummaryEntriesFromOffer.type,
					AmountInRobux = DiscountSummaryEntriesFromOffer.amountInRobux,
					Percent = DiscountSummaryEntriesFromOffer.percent,
					LocalizedDiscountAttribution = DiscountSummaryEntriesFromOffer.localizedDiscountAttribution
				})
			end
		end
		UseDispatchResult(PurchasePromptLiteModule.Thunks.OpenCentralOverlayForUnifiedPurchasePrompt({
			productPayload = { kind = "RobuxUpsell" },
			purchaseCallbacks = {
				onFlowComplete = function()
					-- upvalues: UseDispatchResult (upval), CloseCentralOverlayFunction (upval)
					UseDispatchResult(CloseCentralOverlayFunction())
				end,
				fetchProductInfo = function()
					-- upvalues: PromiseModule (upval), UseSignalStateResult3 (upval), UseOffersCartPricingCalculationsForCartItemsModuleResult (upval), v7 (ref), UseSignalStateResult4 (upval), List (copy)
					return PromiseModule.resolve({
						IsForSale = true,
						Name = "RobuxUpsell",
						PriceInRobux = UseSignalStateResult3 - UseOffersCartPricingCalculationsForCartItemsModuleResult.totalSelectedOffersDiscount,
						SavingsSummaryOverride = if v7 then UseOffersCartPricingCalculationsForCartItemsModuleResult.savingsSummary else nil,
						BasePriceInRobux = if v7 then UseSignalStateResult4 else nil,
						PriceDiscountDetails = if v7 then List else nil
					})
				end
			}
		}))
		UseRefResult.current = true
	end, {
		UseNavigationResult, UseDispatchResult, UseSignalStateResult3,
		UseSignalStateResult4, UseSignalStateResult1,
		UseOffersCartPricingCalculationsForCartItemsModuleResult
	}) else ReactModule.useCallback(function()
		-- upvalues: UseNavigationResult (copy), AvatarScreen (upval), UseRefResult (copy)
		UseNavigationResult.navigate(AvatarScreen.InsufficientRobuxPrompt)
		UseRefResult.current = true
	end, { UseNavigationResult })
	local UseMemoResult5 = if FFlagAXMISWithBlackbird then ReactModule.useMemo(function()
		-- upvalues: UseSignalStateResult1 (copy), DiscountTypeEnum (upval), FFlagAXMISWithOffers (upval), UseOffersCartPricingCalculationsForCartItemsModuleResult (ref), UseSignalStateResult4 (copy), UseSignalStateResult3 (copy)
		local v8 = nil
		
		if UseSignalStateResult1 then
			for _, Value in UseSignalStateResult1 do
				if Value.discountCampaign == DiscountTypeEnum.RobloxPlusSubscription then
					v8 = Value
					break
				end
			end
		end
		if not FFlagAXMISWithOffers then
			return if v8 and UseSignalStateResult4 and UseSignalStateResult3 then {
				itemPrice = {
					basePriceInRobux = UseSignalStateResult4,
					priceInRobux = UseSignalStateResult3,
					discounts = {
						{
							type = DiscountTypeEnum.RobloxPlusSubscription,
							amountInRobux = UseSignalStateResult4 - UseSignalStateResult3,
							percent = v8.robuxDiscountPercentage
						}
					}
				}
			} else nil
		end
		local Copy = table.clone(UseOffersCartPricingCalculationsForCartItemsModuleResult.discountSummaryEntriesFromOffers)
		
		if v8 then
			table.insert(Copy, 1, {
				type = DiscountTypeEnum.RobloxPlusSubscription,
				amountInRobux = UseSignalStateResult4 - UseSignalStateResult3,
				percent = v8.robuxDiscountPercentage
			})
		end
		return {
			itemPrice = {
				basePriceInRobux = UseSignalStateResult4,
				priceInRobux = math.max(UseSignalStateResult3 - UseOffersCartPricingCalculationsForCartItemsModuleResult.totalSelectedOffersDiscount, 0),
				discounts = Copy
			},
			savingsSummary = UseOffersCartPricingCalculationsForCartItemsModuleResult.savingsSummary
		}
	end, {
		UseSignalStateResult4, UseSignalStateResult3, UseSignalStateResult1,
		if FFlagAXMISWithOffers then UseOffersCartPricingCalculationsForCartItemsModuleResult.discountSummaryEntriesFromOffers else nil,
		if FFlagAXMISWithOffers then UseOffersCartPricingCalculationsForCartItemsModuleResult.totalSelectedOffersDiscount else nil,
		if FFlagAXMISWithOffers then UseOffersCartPricingCalculationsForCartItemsModuleResult.savingsSummary else nil
	}) else nil
	local UseResult11 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2_2 (copy), FFlagAXMISEnableMultiShoppingUnifiedEvents (upval), UseSelectorResult9 (copy), UseSelectorResult5 (copy), UseSelectorResult6 (copy), UseSelectorResult7 (copy), UseSelectorResult8 (copy), UseAvatarRouteResult (copy), AvatarScreenProperties (upval), FFlagAXUnifiedEventStrictPayloads (upval), GetUnifiedEventsForMISFunction (upval), UseSignalStateResult (copy), UseSelectorResult1 (copy), UnifiedEventLogEnums (upval), SendUnifiedEventsForMultiItemShoppingFunction (upval), MutedErrorFunction (upval), PurchaseItemsModule (upval), UseNetworkingResult (copy), UseSelectorResult12 (copy), UseResult6 (copy), MapPurchaseItemsResponseModule (upval), UseResult9 (copy), TutilsModule (upval), PurchasePromptLiteModule (copy), p2 (copy), GetIsInsufficientRobuxErrorFunction (upval), UseResult10 (copy), UseNavigationResult (copy), AvatarScreen (upval), UseLocalizationResult (copy)
		UseStateResult2_2(true)
		
		if FFlagAXMISEnableMultiShoppingUnifiedEvents and not pcall(function()
			-- upvalues: UseSelectorResult9 (upval), UseSelectorResult5 (upval), UseSelectorResult6 (upval), UseSelectorResult7 (upval), UseSelectorResult8 (upval), UseAvatarRouteResult (upval), AvatarScreenProperties (upval), FFlagAXUnifiedEventStrictPayloads (upval), GetUnifiedEventsForMISFunction (upval), UseSignalStateResult (upval), UseSelectorResult1 (upval), UnifiedEventLogEnums (upval), SendUnifiedEventsForMultiItemShoppingFunction (upval)
			local UseSelectorResultEntry = UseSelectorResult9[UseSelectorResult5]
			
			if UseSelectorResultEntry ~= nil then
				UseSelectorResultEntry = table.clone(UseSelectorResultEntry)
				UseSelectorResultEntry.itemId = UseSelectorResult5
			end
			local UseSelectorResultEntry1 = UseSelectorResult9[UseSelectorResult6]
			
			if UseSelectorResultEntry1 ~= nil then
				UseSelectorResultEntry1 = table.clone(UseSelectorResultEntry1)
				UseSelectorResultEntry1.itemId = UseSelectorResult6
			end
			if UseSelectorResultEntry then
				UseSelectorResultEntry.isOrganicLook = UseSelectorResult7 == nil
			end
			if UseSelectorResultEntry1 then
				UseSelectorResultEntry1.isOrganicLook = UseSelectorResult8 == nil
			end
			local AvatarScreenProperty = AvatarScreenProperties[UseAvatarRouteResult and (UseAvatarRouteResult.current and UseAvatarRouteResult.current.name)]
			local UnifiedLoggingSurface = if AvatarScreenProperty and AvatarScreenProperty.analyticsData then AvatarScreenProperty.analyticsData.unifiedLoggingSurface else nil
			
			if FFlagAXUnifiedEventStrictPayloads then
				local UnifiedEventsForMIS, UnifiedEventsForMIS2 = GetUnifiedEventsForMISFunction(UseSignalStateResult, UseSelectorResult1, UseSelectorResultEntry, UseSelectorResultEntry1, UnifiedEventLogEnums.MarketplaceUnifiedAction.PURCHASE_ATTEMPT, UnifiedLoggingSurface, UseSelectorResult7, UseSelectorResult8)
				SendUnifiedEventsForMultiItemShoppingFunction(UnifiedEventsForMIS, UnifiedLoggingSurface, UnifiedEventsForMIS2)
			else
				SendUnifiedEventsForMultiItemShoppingFunction(GetUnifiedEventsForMISFunction(UseSignalStateResult, UseSelectorResult1, UseSelectorResultEntry, UseSelectorResultEntry1, UnifiedEventLogEnums.MarketplaceUnifiedAction.PURCHASE_ATTEMPT), UnifiedLoggingSurface)
			end
		end) then
			MutedErrorFunction("Failed to send unified events for multi-item shopping purchase attempt")
		end
		PurchaseItemsModule({
			networkImpl = UseNetworkingResult,
			userId = UseSelectorResult12,
			lookId = UseSelectorResult5,
			makeupLookId = if FFlagAXMISEnableMultiShoppingUnifiedEvents then UseSelectorResult6 else nil,
			lineItems = UseResult6()
		}):andThen(function(Result)
			-- upvalues: MapPurchaseItemsResponseModule (upval), UseResult9 (upval), TutilsModule (upval), UseSelectorResult1 (upval), PurchasePromptLiteModule (upval), p2 (upval)
			if Result.isJSONValid and Result.responseCode == 200 then
				UseResult9(MapPurchaseItemsResponseModule(Result.responseBody), TutilsModule.deepCopy(UseSelectorResult1))
				PurchasePromptLiteModule.Events.firePurchaseCompleted()
				
				if p2.fetchUserRobux then
					p2.fetchUserRobux()
				end
			end
		end):catch(function(Err)
			-- upvalues: GetIsInsufficientRobuxErrorFunction (upval), UseResult10 (upval), UseNavigationResult (upval), AvatarScreen (upval), UseSignalStateResult (upval), UseLocalizationResult (upval)
			if GetIsInsufficientRobuxErrorFunction(Err) then
				UseResult10()
			else
				UseNavigationResult.navigate(AvatarScreen.GenericPrompt, {
					titleText = if #UseSignalStateResult == 1 then UseLocalizationResult.purchaseFailedTitle else UseLocalizationResult.purchaseFailedTitlePlural,
					bodyText = UseLocalizationResult.purchaseFailedUnknownError,
					buttonText = UseLocalizationResult.purchaseFailedButton
				})
			end
		end):finally(function()
			-- upvalues: UseStateResult2_2 (upval)
			UseStateResult2_2(false)
		end)
	end, {
		UseResult6, UseSelectorResult12, UseNetworkingResult, UseResult10,
		p2.fetchUserRobux, UseResult9, UseSignalStateResult, UseLocalizationResult,
		UseNavigationResult, UseSelectorResult5,
		if FFlagAXMISEnableMultiShoppingUnifiedEvents then UseSelectorResult6 else nil,
		if FFlagAXMISEnableMultiShoppingUnifiedEvents then UseSelectorResult9 else nil,
		if FFlagAXMISEnableMultiShoppingUnifiedEvents then UseSelectorResult1 else nil,
		if FFlagAXMISEnableMultiShoppingUnifiedEvents then UseSelectorResult7 else nil,
		if FFlagAXMISEnableMultiShoppingUnifiedEvents then UseSelectorResult8 else nil,
		if FFlagAXMISEnableMultiShoppingUnifiedEvents then UseAvatarRouteResult else nil,
		PurchasePromptLiteModule.Events.firePurchaseCompleted
	})
	
	return {
		canPurchase = UseSignalStateResult2,
		cartItems = UseMemoResult2,
		discounts = if FFlagAXMISWithBlackbird then UseSignalStateResult1 else nil,
		erroredItemCount = UseSignalStateResult5,
		isPurchasing = UseStateResult3,
		isVisible = UseMemoResult1,
		hideBuyOptions = if FFlagAXEnableExpiredUserLookCheckout then UseMemoResult3 else nil,
		shouldShowBlackbirdUpsellBanner = if FFlagAXMISWithBlackbird then UseMemoResult4 else nil,
		isWearAfterPurchaseChecked = UseStateResult,
		isAddToMyAvatarsChecked = UseStateResult1,
		isSaveOptionsOpen = IsSaveOptionsOpen,
		onCheckoutButtonActivated = ReactModule.useCallback(function()
			-- upvalues: FFlagAXMISWithOffers (upval), UseSignalStateResult3 (copy), UseOffersCartPricingCalculationsForCartItemsModuleResult (ref), UseSelectorResult13 (copy), UseResult10 (copy), UseResult11 (copy)
			local UseSignalStateResultDelta = if FFlagAXMISWithOffers then UseSignalStateResult3 - UseOffersCartPricingCalculationsForCartItemsModuleResult.totalSelectedOffersDiscount else UseSignalStateResult3
			
			if UseSelectorResult13 and UseSelectorResult13 < UseSignalStateResultDelta then
				UseResult10()
			else
				UseResult11()
			end
		end, {
			UseSelectorResult13,
			UseSignalStateResult3,
			UseResult11,
			UseResult10,
			if FFlagAXMISWithOffers then UseOffersCartPricingCalculationsForCartItemsModuleResult.totalSelectedOffersDiscount else nil
		}),
		onOpenItemDetailsPage = UseResult1,
		onRemoveItem = UseResult,
		onUnavailableButtonActivated = UseResult2,
		onWearAfterPurchaseToggle = UseResult3,
		onAddToMyAvatarsToggle = UseResult4,
		onSaveOptionsOpenToggle = UseResult5,
		purchasableItemsTotalPriceInRobux = if FFlagAXMISWithOffers then math.max(UseSignalStateResult3 - UseOffersCartPricingCalculationsForCartItemsModuleResult.totalSelectedOffersDiscount, 0) else UseSignalStateResult3,
		purchasableItemsTotalOriginalPriceInRobux = UseSignalStateResult4,
		robloxSubscriptionProducts = if FFlagAXMISWithBlackbird then v4 else nil,
		discountSummaryProps = if FFlagAXMISWithBlackbird then UseMemoResult5 else nil,
		offersAvailable = if FFlagAXMISWithOffers then UseOffersCartPricingCalculationsForCartItemsModuleResult.offersAvailable else nil,
		handleDeselectOfferId = if FFlagAXMISWithOffers then UseOffersCartPricingCalculationsForCartItemsModuleResult.handleDeselectOfferId else nil
	}
end