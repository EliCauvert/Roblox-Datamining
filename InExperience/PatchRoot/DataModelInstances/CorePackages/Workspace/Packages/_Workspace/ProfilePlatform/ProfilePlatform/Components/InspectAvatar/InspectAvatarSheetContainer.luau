-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 17.3ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local DashModule = require(Parent.Dash)
local FoundationModule = require(Parent.Foundation)
local UserLibModule = require(Parent.UserLib)
local RoactUtilsModule = require(Parent.RoactUtils)
local RobloxAppHooksModule = require(Parent.RobloxAppHooks)
local Constants = UserLibModule.Utils.Constants
local GetRbxthumbWithTypeSizeAndOptionsFunction = UserLibModule.Utils.getRbxthumbWithTypeSizeAndOptions
local UseSelectorFunction = RoactUtilsModule.Hooks.RoactRodux.useSelector
local ConstantsModule = require(ProfilePlatform.Common.Constants)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local UseAvatarBackgroundFromWrapperModule = require(ProfilePlatform.Hooks.useAvatarBackgroundFromWrapper)
local UseProfileJsonComponentModule = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local UseProfileWrapperContextModule = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local UseProfileAnalyticsContextModule = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local UseMarketplaceAnalyticsContextModule = require(ProfilePlatform.Hooks.useMarketplaceAnalyticsContext)
local EventNamesModule = require(ProfilePlatform.Analytics.EventNames)
local UseProfileCardWidthFunction = require(Parent.ProfilePlatformCommon).Hooks.useProfileCardWidth
local UseProfileFormFactorModule = require(ProfilePlatform.Hooks.useProfileFormFactor)
local FFlagSocialEnableProfileInspectAndBuyAnalytics = require(Parent.SharedFlags).FFlagSocialEnableProfileInspectAndBuyAnalytics
local FFlagProfileInspectAvatarBackgroundModule = require(ProfilePlatform.Flags.FFlagProfileInspectAvatarBackground)
local FFlagProfileUnifiedPurchaseLoggingModule = require(ProfilePlatform.Flags.FFlagProfileUnifiedPurchaseLogging)
local FFlagProfileInspectAvatarSpin = require(Parent.SharedFlags).FFlagProfileInspectAvatarSpin
local FFlagProfileInspectAvatarSlideIn = require(Parent.SharedFlags).FFlagProfileInspectAvatarSlideIn
local GetInspectAvatarHeroStoreModule = if FFlagProfileInspectAvatarSlideIn then require(ProfilePlatform.Stores.GetInspectAvatarHeroStore) else nil
local UseInspectAvatarSlideInModule = if FFlagProfileInspectAvatarSlideIn then require(script.Parent.SlideIn.useInspectAvatarSlideIn) else nil
local UseProfileScrollContextModule = require(ProfilePlatform.Contexts.ProfileScrollContext.useProfileScrollContext)
local _ = require(Parent.EditProfileBackground)
local UseInspectAvatarDataModule = require(script.Parent.useInspectAvatarData)
local InspectAvatarUtilsModule = require(script.Parent.InspectAvatarUtils)
local InspectAvatarSheetModule = require(script.Parent.InspectAvatarSheet)
local _ = require(script.Parent.SpinnableAvatarViewport.Types)
local _ = require(ProfilePlatform.Common.Types)
local _ = require(ProfilePlatform.Analytics.sendProfilePurchaseEvents)
local IsItemPurchasableFunction = InspectAvatarUtilsModule.isItemPurchasable
local GetPriceStatusFunction = InspectAvatarUtilsModule.getPriceStatus
local PriceStatusEnum = InspectAvatarUtilsModule.PriceStatusEnum
local Config = {
	pin = "InspectAvatarPin",
	callout = "InspectAvatarCallout"
}

local function isFullyOnScreen(Frame: Frame): boolean
	local LayerCollector = Frame:FindFirstAncestorWhichIsA("LayerCollector")
	
	if LayerCollector then
		local AbsolutePosition = Frame.AbsolutePosition
		local AbsoluteSize = Frame.AbsoluteSize
		local AbsoluteSize1 = LayerCollector.AbsoluteSize
		
		return AbsoluteSize.X > 0 and (AbsoluteSize.Y > 0 and (AbsolutePosition.X >= 0 and (AbsolutePosition.Y >= 0 and AbsolutePosition.X + AbsoluteSize.X <= AbsoluteSize1.X))) and AbsolutePosition.Y + AbsoluteSize.Y <= AbsoluteSize1.Y
	else
		return false
	end
end

return function(p1)
	-- upvalues: UseProfileWrapperContextModule (copy), UseProfileAnalyticsContextModule (copy), UseMarketplaceAnalyticsContextModule (copy), RobloxAppHooksModule (copy), UseProfileFormFactorModule (copy), EnumsModule (copy), UseSelectorFunction (copy), UseProfileCardWidthFunction (copy), UseProfileJsonComponentModule (copy), GetRbxthumbWithTypeSizeAndOptionsFunction (copy), Constants (copy), ConstantsModule (copy), FFlagProfileInspectAvatarBackgroundModule (copy), UseAvatarBackgroundFromWrapperModule (copy), UseInspectAvatarDataModule (copy), ReactModule (copy), IsItemPurchasableFunction (copy), DashModule (copy), FFlagProfileInspectAvatarSpin (copy), InspectAvatarUtilsModule (copy), FFlagProfileUnifiedPurchaseLoggingModule (copy), GetPriceStatusFunction (copy), PriceStatusEnum (copy), FFlagSocialEnableProfileInspectAndBuyAnalytics (copy), EventNamesModule (copy), FFlagProfileInspectAvatarSlideIn (copy), UseProfileScrollContextModule (copy), GetInspectAvatarHeroStoreModule (copy), isFullyOnScreen (copy), FoundationModule (copy), UseInspectAvatarSlideInModule (copy), Config (copy), InspectAvatarSheetModule (copy)
	local UseProfileWrapperContextModuleResult = UseProfileWrapperContextModule()
	local UseProfileAnalyticsContextModuleResult = UseProfileAnalyticsContextModule()
	local UseMarketplaceAnalyticsContextModuleResult = UseMarketplaceAnalyticsContextModule()
	local UseLocalRobuxBalanceResult = RobloxAppHooksModule.useLocalRobuxBalance()
	local UseProfileFormFactorModuleResult = UseProfileFormFactorModule()
	local IsFormFactorMatch = UseProfileFormFactorModuleResult.formFactor == EnumsModule.ProfileFormFactor.Wide
	local ProfileId = UseProfileWrapperContextModuleResult.profileId
	local UseSelectorResult = UseSelectorFunction(function(p2)
		return p2.TopBar.statusBarHeight
	end)
	local UseSelectorResult1 = if IsFormFactorMatch then 0 else UseSelectorResult
	local UseProfileCardWidthResult: number = UseProfileCardWidthFunction()
	local Floored: number = if IsFormFactorMatch then 400 else math.floor(UseProfileCardWidthResult * 0.75)
	local UseProfileJsonComponentModuleResult = UseProfileJsonComponentModule(EnumsModule.Components.UserProfileHeader)
	local Username = UseProfileJsonComponentModuleResult.names and UseProfileJsonComponentModuleResult.names.username or ""
	local RbxthumbWithTypeSizeAndOptions = GetRbxthumbWithTypeSizeAndOptionsFunction(ProfileId, Constants.RbxthumbTypes.Avatar, ConstantsModule.AVATAR_THUMBNAIL_SIZE)
	local UseAvatarBackgroundFromWrapperModuleResult = if FFlagProfileInspectAvatarBackgroundModule then UseAvatarBackgroundFromWrapperModule() else nil
	local UseInspectAvatarDataModuleResult = UseInspectAvatarDataModule(UseProfileJsonComponentModule(EnumsModule.Components.CurrentlyWearing).assets or {})
	local DisplayItems = UseInspectAvatarDataModuleResult.displayItems
	local UseStateResult, UseStateResult2 = ReactModule.useState({})
	local UseRefResult = ReactModule.useRef({})
	ReactModule.useEffect(function()
		-- upvalues: DisplayItems (copy), IsItemPurchasableFunction (upval), UseRefResult (copy), UseStateResult2 (copy), DashModule (upval)
		if #DisplayItems == 0 then return end
		local T = {}
		local Flag = false
		
		for _, DisplayItem in DisplayItems do
			local Id = DisplayItem.id
			
			if IsItemPurchasableFunction(DisplayItem) and not UseRefResult.current[Id] then
				UseRefResult.current[Id] = true
				T[Id] = true
				Flag = true
			end
		end
		if Flag then
			UseStateResult2(function(p2)
				-- upvalues: DashModule (upval), T (copy)
				return DashModule.join(p2, T)
			end)
		end
	end, { DisplayItems })
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: UseStateResult2 (copy), DashModule (upval)
		UseStateResult2(function(p3)
			-- upvalues: DashModule (upval), p2 (copy)
			return DashModule.join(p3, { [p2] = not p3[p2] })
		end)
	end, {})
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: FFlagProfileInspectAvatarSpin (upval), DisplayItems (copy), UseStateResult (copy), InspectAvatarUtilsModule (upval), FFlagProfileUnifiedPurchaseLoggingModule (upval), IsItemPurchasableFunction (upval), GetPriceStatusFunction (upval), PriceStatusEnum (upval), EnumsModule (upval)
		if FFlagProfileInspectAvatarSpin then
			local List = {}
			
			for _, DisplayItem in DisplayItems do
				if DisplayItem.id and UseStateResult[DisplayItem.id] then
					table.insert(List, DisplayItem)
				end
			end
			return InspectAvatarUtilsModule.buildPurchaseRequest(List, FFlagProfileUnifiedPurchaseLoggingModule)
		else
			local LineItems = {}
			local TotalPrice = 0
			local Count = 0
			local List1 = {}
			local PurchasedItemIds = {}
			local PurchasedBundleIds = {}
			local T = if FFlagProfileUnifiedPurchaseLoggingModule then {} else nil
			local T1 = {}
			
			for _, DisplayItem in DisplayItems do
				if DisplayItem.id then
					local Id = DisplayItem.id
					
					if UseStateResult[Id] and IsItemPurchasableFunction(DisplayItem) then
						local EffectivePrice: number = InspectAvatarUtilsModule.getEffectivePrice(DisplayItem)
						table.insert(LineItems, {
							collectibleProductId = GetPriceStatusFunction(DisplayItem) == PriceStatusEnum.PurchaseFromResale and DisplayItem.collectibleItemDetails and DisplayItem.collectibleItemDetails.collectibleLowestAvailableResaleProductId or DisplayItem.collectibleProductId,
							agreedPriceRobux = EffectivePrice
						})
						TotalPrice += EffectivePrice
						Count += 1
						table.insert(PurchasedItemIds, Id)
						
						if FFlagProfileUnifiedPurchaseLoggingModule and T then
							table.insert(T, {
								itemId = Id,
								itemType = DisplayItem.itemType,
								itemSubType = tonumber(DisplayItem.itemSubType),
								priceInRobux = EffectivePrice
							})
						end
						if DisplayItem.itemType == EnumsModule.ItemTypes.Bundle then
							table.insert(PurchasedBundleIds, Id)
						end
						if #DisplayItem.bundleAssetIds > 0 then
							for _, BundleAssetId in DisplayItem.bundleAssetIds do
								if not T1[BundleAssetId] then
									T1[BundleAssetId] = true
									table.insert(List1, BundleAssetId)
								end
							end
						else
							local Number: number? = tonumber(DisplayItem.id)
							
							if Number and not T1[Number] then
								T1[Number] = true
								table.insert(List1, Number)
							end
						end
					end
				end
			end
			return {
				lineItems = LineItems,
				totalPrice = TotalPrice,
				count = Count,
				purchasedWearIds = List1,
				purchasedItemIds = PurchasedItemIds,
				purchasedBundleIds = PurchasedBundleIds,
				purchasedItems = T
			}
		end
	end, { DisplayItems, UseStateResult })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: DisplayItems (copy)
		local Numbers = {}
		
		for _, DisplayItem in DisplayItems do
			local Number: number? = tonumber(DisplayItem.id)
			local Number1: number? = tonumber(DisplayItem.itemSubType)
			
			if Number and Number1 then
				Numbers[Number] = Number1
			end
			if DisplayItem.assetsInBundle then
				for _, Value in DisplayItem.assetsInBundle do
					local Number2: number? = tonumber(Value.id)
					local Number21: number? = tonumber(Value.assetType)
					
					if Number2 and Number21 then
						Numbers[Number2] = Number21
					end
				end
			end
		end
		return Numbers
	end, { DisplayItems })
	local UseResult1 = if FFlagProfileInspectAvatarSpin then ReactModule.useCallback(function(p2, Source, OwnedAssetIds)
		-- upvalues: FFlagSocialEnableProfileInspectAndBuyAnalytics (upval), UseProfileAnalyticsContextModuleResult (copy), EventNamesModule (upval), UseProfileWrapperContextModuleResult (copy), UseLocalRobuxBalanceResult (copy), p1 (copy), EnumsModule (upval), UseInspectAvatarDataModuleResult (copy), FFlagProfileUnifiedPurchaseLoggingModule (upval), UseMemoResult1 (copy)
		if FFlagSocialEnableProfileInspectAndBuyAnalytics then
			UseProfileAnalyticsContextModuleResult.fireAnalyticsEvent(EventNamesModule.InspectAvatarBuyClicked, {
				profileSessionId = UseProfileWrapperContextModuleResult.profileSessionId,
				itemIds = table.concat(p2.purchasedItemIds, ","),
				totalPrice = p2.totalPrice,
				source = Source
			})
		end
		if UseLocalRobuxBalanceResult ~= nil and UseLocalRobuxBalanceResult < p2.totalPrice then
			p1.navigation.navigate(EnumsModule.Screens.InsufficientRobuxDialog, {
				totalPrice = p2.totalPrice,
				robuxBalance = UseLocalRobuxBalanceResult
			})
		else
			p1.navigation.navigate(EnumsModule.Screens.PurchaseConfirmationModal, {
				totalPrice = p2.totalPrice,
				itemCount = p2.count,
				purchasableLineItems = p2.lineItems,
				userId = UseInspectAvatarDataModuleResult.localUserId,
				purchasedWearIds = p2.purchasedWearIds,
				ownedAssetIds = OwnedAssetIds,
				purchasedItemIds = p2.purchasedItemIds,
				purchasedBundleIds = p2.purchasedBundleIds,
				purchasedItems = if FFlagProfileUnifiedPurchaseLoggingModule then p2.purchasedItems else nil,
				wearTypeMap = UseMemoResult1,
				robuxBalance = UseLocalRobuxBalanceResult,
				source = Source
			})
		end
	end, {
		UseInspectAvatarDataModuleResult.localUserId, p1.navigation, UseMemoResult1,
		UseLocalRobuxBalanceResult,
		if FFlagSocialEnableProfileInspectAndBuyAnalytics then UseProfileAnalyticsContextModuleResult else nil,
		if FFlagSocialEnableProfileInspectAndBuyAnalytics then UseProfileWrapperContextModuleResult.profileSessionId else nil
	}) else nil
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseMemoResult (copy), UseInspectAvatarDataModuleResult (copy), FFlagProfileInspectAvatarSpin (upval), UseResult1 (copy), FFlagSocialEnableProfileInspectAndBuyAnalytics (upval), UseProfileAnalyticsContextModuleResult (copy), EventNamesModule (upval), UseProfileWrapperContextModuleResult (copy), UseLocalRobuxBalanceResult (copy), p1 (copy), EnumsModule (upval), FFlagProfileUnifiedPurchaseLoggingModule (upval), UseMemoResult1 (copy)
		if #UseMemoResult.lineItems == 0 or not UseInspectAvatarDataModuleResult.localUserId then return end
		if FFlagProfileInspectAvatarSpin then
			UseResult1(UseMemoResult, "buyAll", UseInspectAvatarDataModuleResult.ownedAssetIds)
			
			return
		end
		if FFlagSocialEnableProfileInspectAndBuyAnalytics then
			UseProfileAnalyticsContextModuleResult.fireAnalyticsEvent(EventNamesModule.InspectAvatarBuyClicked, {
				profileSessionId = UseProfileWrapperContextModuleResult.profileSessionId,
				itemIds = table.concat(UseMemoResult.purchasedItemIds, ","),
				totalPrice = UseMemoResult.totalPrice
			})
		end
		if UseLocalRobuxBalanceResult ~= nil and UseLocalRobuxBalanceResult < UseMemoResult.totalPrice then
			p1.navigation.navigate(EnumsModule.Screens.InsufficientRobuxDialog, {
				totalPrice = UseMemoResult.totalPrice,
				robuxBalance = UseLocalRobuxBalanceResult
			})
		else
			p1.navigation.navigate(EnumsModule.Screens.PurchaseConfirmationModal, {
				totalPrice = UseMemoResult.totalPrice,
				itemCount = UseMemoResult.count,
				purchasableLineItems = UseMemoResult.lineItems,
				userId = UseInspectAvatarDataModuleResult.localUserId,
				purchasedWearIds = UseMemoResult.purchasedWearIds,
				ownedAssetIds = UseInspectAvatarDataModuleResult.ownedAssetIds,
				purchasedItemIds = UseMemoResult.purchasedItemIds,
				purchasedBundleIds = UseMemoResult.purchasedBundleIds,
				purchasedItems = if FFlagProfileUnifiedPurchaseLoggingModule then UseMemoResult.purchasedItems else nil,
				wearTypeMap = UseMemoResult1,
				robuxBalance = UseLocalRobuxBalanceResult
			})
		end
	end, {
		UseMemoResult, UseInspectAvatarDataModuleResult.localUserId,
		UseInspectAvatarDataModuleResult.ownedAssetIds, p1.navigation, UseMemoResult1,
		UseLocalRobuxBalanceResult,
		if FFlagSocialEnableProfileInspectAndBuyAnalytics then UseProfileAnalyticsContextModuleResult else nil,
		if FFlagSocialEnableProfileInspectAndBuyAnalytics then UseProfileWrapperContextModuleResult.profileSessionId else nil,
		if FFlagProfileInspectAvatarSpin then UseResult1 else nil
	})
	local UseResult3 = if FFlagProfileInspectAvatarSpin then ReactModule.useCallback(function(Id)
		-- upvalues: UseInspectAvatarDataModuleResult (copy), DisplayItems (copy), InspectAvatarUtilsModule (upval), FFlagProfileUnifiedPurchaseLoggingModule (upval), UseResult1 (copy)
		if not UseInspectAvatarDataModuleResult.localUserId or UseInspectAvatarDataModuleResult.isLoading then return end
		local v1 = nil
		
		for _, DisplayItem in DisplayItems do
			if DisplayItem.id == Id then
				v1 = DisplayItem
				break
			end
		end
		if not v1 then return end
		local PurchaseRequest = InspectAvatarUtilsModule.buildPurchaseRequest({ v1 }, FFlagProfileUnifiedPurchaseLoggingModule)
		
		if PurchaseRequest.count ~= 0 then
			UseResult1(PurchaseRequest, "callout", {})
		end
	end, {
		DisplayItems,
		UseInspectAvatarDataModuleResult.localUserId,
		UseInspectAvatarDataModuleResult.isLoading,
		UseResult1
	}) else nil
	local UseResult4 = ReactModule.useCallback(function()
		-- upvalues: p1 (copy)
		p1.navigation.pop()
	end, { p1.navigation })
	local IsFormFactorMatch1 = if FFlagProfileInspectAvatarSlideIn then UseProfileFormFactorModuleResult.formFactor == EnumsModule.ProfileFormFactor.PeekView else nil
	local IsPeekViewFullyOpen = if FFlagProfileInspectAvatarSlideIn then UseProfileScrollContextModule().isPeekViewFullyOpen else nil
	local UseStateResult1 = if FFlagProfileInspectAvatarSlideIn then ReactModule.useState(function()
		-- upvalues: GetInspectAvatarHeroStoreModule (upval), ProfileId (copy), IsFormFactorMatch1 (copy), IsPeekViewFullyOpen (copy), isFullyOnScreen (upval)
		local Scene = GetInspectAvatarHeroStoreModule(false).getScenes(false)[tostring(ProfileId)]
		
		return if Scene and (not IsFormFactorMatch1 or IsPeekViewFullyOpen and isFullyOnScreen(Scene.viewportFrame)) then Scene else nil
	end) else nil
	local IsReducedMotion = if FFlagProfileInspectAvatarSlideIn then FoundationModule.Hooks.usePreferences().reducedMotion == true else nil
	local UseInspectAvatarSlideInModuleResult = if FFlagProfileInspectAvatarSlideIn then UseInspectAvatarSlideInModule({
		scene = UseStateResult1,
		userId = tostring(ProfileId),
		onClosed = UseResult4,
		reducedMotion = IsReducedMotion,
		keepScroll = IsFormFactorMatch1
	}) else nil
	local HasUseStateResult: boolean = FFlagProfileInspectAvatarSlideIn and UseStateResult1 ~= nil
	local UseResult5 = ReactModule.useCallback(function()
		-- upvalues: p1 (copy), UseProfileWrapperContextModuleResult (copy)
		p1.navigation.pop()
		task.defer(function()
			-- upvalues: UseProfileWrapperContextModuleResult (upval)
			UseProfileWrapperContextModuleResult.navigateTo.previousView(false)
		end)
	end, {
		p1.navigation,
		UseProfileWrapperContextModuleResult.navigateTo
	})
	local UseResult6 = ReactModule.useCallback(function(p2, p3, p4, p5)
		-- upvalues: UseProfileWrapperContextModuleResult (copy), UseProfileAnalyticsContextModuleResult (copy), EventNamesModule (upval), FFlagProfileInspectAvatarSpin (upval), Config (upval), UseMarketplaceAnalyticsContextModuleResult (copy)
		UseProfileWrapperContextModuleResult.navigateTo.itemOrBundleDetails(p2, p3)
		UseProfileAnalyticsContextModuleResult.fireAnalyticsEvent(EventNamesModule.CatalogItemOpened, {
			btnContext = FFlagProfileInspectAvatarSpin and p5 and Config[p5] or "InspectAvatar",
			btnUnitId = tostring(p2),
			btnSortPosition = tostring(p4)
		})
		UseProfileWrapperContextModuleResult.externalAnalytics.catalogAnalytics.clickCatalogItemFromProfile(UseMarketplaceAnalyticsContextModuleResult, p2, p3, "InspectAvatar", p4)
	end, {
		UseProfileWrapperContextModuleResult.navigateTo.itemOrBundleDetails,
		UseProfileWrapperContextModuleResult.externalAnalytics.catalogAnalytics,
		UseProfileAnalyticsContextModuleResult,
		UseMarketplaceAnalyticsContextModuleResult
	})
	local UseRefResult1 = if FFlagProfileInspectAvatarSpin then ReactModule.useRef(false) else nil
	local UseResult7 = if FFlagProfileInspectAvatarSpin then ReactModule.useCallback(function()
		-- upvalues: UseRefResult1 (copy), FFlagSocialEnableProfileInspectAndBuyAnalytics (upval), UseProfileAnalyticsContextModuleResult (copy), EventNamesModule (upval), UseProfileWrapperContextModuleResult (copy)
		if UseRefResult1.current then return end
		UseRefResult1.current = true
		
		if FFlagSocialEnableProfileInspectAndBuyAnalytics then
			UseProfileAnalyticsContextModuleResult.fireAnalyticsEvent(EventNamesModule.InspectAvatarSpinStarted, {
				profileSessionId = UseProfileWrapperContextModuleResult.profileSessionId
			})
		end
	end, {
		UseProfileAnalyticsContextModuleResult,
		UseProfileWrapperContextModuleResult.profileSessionId
	}) else nil
	local UseRefResult2 = if FFlagProfileInspectAvatarSpin then ReactModule.useRef(nil) else nil
	local UseResult8 = if FFlagProfileInspectAvatarSpin then ReactModule.useCallback(function(List)
		-- upvalues: InspectAvatarUtilsModule (upval), UseRefResult2 (copy), FFlagSocialEnableProfileInspectAndBuyAnalytics (upval), UseProfileAnalyticsContextModuleResult (copy), EventNamesModule (upval), UseProfileWrapperContextModuleResult (copy)
		local List1 = {}
		local List2 = {}
		
		for _, Value in List do
			table.insert(List1, Value.id)
			table.insert(List2, (tostring(InspectAvatarUtilsModule.getEffectivePrice(Value))))
		end
		local Copy = table.clone(List1)
		table.sort(Copy)
		local Joined = table.concat(Copy, ",")
		
		if Joined == UseRefResult2.current then return end
		UseRefResult2.current = Joined
		
		if FFlagSocialEnableProfileInspectAndBuyAnalytics then
			UseProfileAnalyticsContextModuleResult.fireAnalyticsEvent(EventNamesModule.InspectAvatarCalloutsShown, {
				profileSessionId = UseProfileWrapperContextModuleResult.profileSessionId,
				itemIds = table.concat(List1, ","),
				prices = table.concat(List2, ","),
				count = #List1
			})
		end
	end, {
		UseProfileAnalyticsContextModuleResult,
		UseProfileWrapperContextModuleResult.profileSessionId
	}) else nil
	local UseRefResult3 = if FFlagProfileInspectAvatarSpin then ReactModule.useRef(nil) else nil
	local UseResult9 = if FFlagProfileInspectAvatarSpin then ReactModule.useCallback(function(p2, p3, p4)
		-- upvalues: UseRefResult3 (copy), UseResult6 (copy)
		local Current = UseRefResult3.current
		
		if not Current or not Current.focusItem(p2) then
			UseResult6(p2, p3, p4)
		end
	end, { UseResult6 }) else nil
	
	return ReactModule.createElement(InspectAvatarSheetModule, {
		displayItems = DisplayItems,
		selectedItems = UseStateResult,
		isLoading = UseInspectAvatarDataModuleResult.isLoading,
		username = Username,
		profileId = ProfileId,
		avatarThumbnail = RbxthumbWithTypeSizeAndOptions,
		avatarBackgroundImage = if FFlagProfileInspectAvatarBackgroundModule then UseAvatarBackgroundFromWrapperModuleResult else nil,
		avatarViewportHeight = Floored,
		cardWidth = UseProfileCardWidthResult,
		topOffset = UseSelectorResult1,
		purchaseSummary = {
			totalPrice = UseMemoResult.totalPrice,
			count = UseMemoResult.count
		},
		onToggleItem = UseResult,
		onBuyAll = UseResult2,
		onClose = if FFlagProfileInspectAvatarSlideIn and HasUseStateResult then UseInspectAvatarSlideInModuleResult.requestClose else UseResult4,
		onDismiss = UseResult5,
		openItemDetails = UseResult6,
		onBuyItem = if FFlagProfileInspectAvatarSpin then UseResult3 else nil,
		slideIn = if FFlagProfileInspectAvatarSlideIn and HasUseStateResult then UseInspectAvatarSlideInModuleResult else nil,
		openRowItem = if FFlagProfileInspectAvatarSpin then UseResult9 else nil,
		spinControllerRef = if FFlagProfileInspectAvatarSpin then UseRefResult3 else nil,
		onSpinStarted = if FFlagProfileInspectAvatarSpin then UseResult7 else nil,
		onCalloutsShown = if FFlagProfileInspectAvatarSpin then UseResult8 else nil
	})
end