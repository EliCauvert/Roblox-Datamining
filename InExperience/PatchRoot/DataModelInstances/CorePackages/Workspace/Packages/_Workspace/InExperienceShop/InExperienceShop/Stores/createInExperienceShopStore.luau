local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local PromiseModule = require(Parent.Promise)
local SharedFlagsModule = require(Parent.SharedFlags)
local PioneerInfo = require(Parent.PioneerUtils).PioneerInfo
local CreateSignalFunction = require(Parent.Signals).createSignal
local InExperienceOffersModule = require(Parent.InExperienceOffers)
local FFlagEnableOffersPrefetch = SharedFlagsModule.FFlagEnableOffersPrefetch
local FFlagOfferNineDotActivityIndicator = SharedFlagsModule.FFlagOfferNineDotActivityIndicator
local FFlagOfferNotifyOnGlobalIcon = SharedFlagsModule.FFlagOfferNotifyOnGlobalIcon
local FFlagHideOfferNotificationsWhenShopEmpty = SharedFlagsModule.FFlagHideOfferNotificationsWhenShopEmpty
local ConstantsModule = require(InExperienceShop.Constants)
local _ = require(InExperienceShop.Types)
local HasOfferEligibleCategoryModule = require(InExperienceShop.Utils.hasOfferEligibleCategory)
local ErrorsModule = require(InExperienceShop.Api.Errors)
local FetchAllShopDataModule = require(InExperienceShop.Api.fetchAllShopData)
local FetchShopWidgetsOnlyModule = require(InExperienceShop.Api.fetchShopWidgetsOnly)
local FetchRobuxWidgetsAfterPurchaseModule = require(InExperienceShop.Api.fetchRobuxWidgetsAfterPurchase)
local MergeRobuxShopDataModule = require(InExperienceShop.Api.mergeRobuxShopData)
local MultiGetProductInfoModule = require(InExperienceShop.Api.multiGetProductInfo)
local StreamMultiGetProductInfoModule = require(InExperienceShop.Api.streamMultiGetProductInfo)
local LogCounterModule = require(InExperienceShop.Internal.logCounter)
local ShopDebugLoggerModule = require(InExperienceShop.Internal.ShopDebugLogger)
local ProductInfoFailedItemsCounterModule = require(InExperienceShop.Events.ProductInfoFailedItemsCounter)
local UserOwnsGamePassModule = require(InExperienceShop.Api.userOwnsGamePass)
local UserOwnsGamePassHttpModule = require(InExperienceShop.Api.userOwnsGamePassHttp)
local FetchGamePassTrialAvailabilitiesModule = require(InExperienceShop.Api.fetchGamePassTrialAvailabilities)
local RedeemGamePassTrialModule = require(InExperienceShop.Api.redeemGamePassTrial)
local GetPassOwnershipModule = require(InExperienceShop.Api.getPassOwnership)
local FFlagShopUseMockDataModule = require(InExperienceShop.Flags.FFlagShopUseMockData)
local FFlagShopUseMockUserOwnsGamePassModule = require(InExperienceShop.Flags.FFlagShopUseMockUserOwnsGamePass)
local FFlagShopUseMockGamePassTrialAvailabilitiesModule = require(InExperienceShop.Flags.FFlagShopUseMockGamePassTrialAvailabilities)
local FFlagShopUseMockGamePassTrialRedemptionModule = require(InExperienceShop.Flags.FFlagShopUseMockGamePassTrialRedemption)
local FFlagMockGetGamePassOwnershipModule = require(InExperienceShop.Flags.FFlagMockGetGamePassOwnership)
local FFlagUseGetGamePassOwnershipApi = SharedFlagsModule.FFlagUseGetGamePassOwnershipApi
local FFlagLuaAppEnableGamePassFreeTrialsModule = require(InExperienceShop.Flags.FFlagLuaAppEnableGamePassFreeTrials)
local FFlagUseRedeemGamePassFreeTrialApiModule = require(InExperienceShop.Flags.FFlagUseRedeemGamePassFreeTrialApi)
local FFlagEnableFreeTrialTopBarChipModule = require(InExperienceShop.Flags.FFlagEnableFreeTrialTopBarChip)
local FFlagEnableGamePassTrialUnifiedLoggingModule = require(InExperienceShop.Flags.FFlagEnableGamePassTrialUnifiedLogging)
local FFlagCloseShopOnTrialRedemptionModule = require(InExperienceShop.Flags.FFlagCloseShopOnTrialRedemption)
local FFlagShopUseMockMultiGetProductInfoModule = require(InExperienceShop.Flags.FFlagShopUseMockMultiGetProductInfo)
local FFlagEnableShopExposureLoggingModule = require(InExperienceShop.Flags.FFlagEnableShopExposureLogging)
local FFlagEnableShopFlagLinkedExposureLoggingModule = require(InExperienceShop.Flags.FFlagEnableShopFlagLinkedExposureLogging)
local FStringExperienceShopFlagLinkedLayerModule = require(InExperienceShop.Flags.FStringExperienceShopFlagLinkedLayer)
local FStringExperienceShopLayer1Module = require(InExperienceShop.Flags.FStringExperienceShopLayer1)
local FStringExperienceShopLayer2Module = require(InExperienceShop.Flags.FStringExperienceShopLayer2)
local FFlagRefetchRobuxWidgetAfterPurchaseModule = require(InExperienceShop.Flags.FFlagRefetchRobuxWidgetAfterPurchase)
local FFlagRefetchShopWidgetsAfterPassPurchaseModule = require(InExperienceShop.Flags.FFlagRefetchShopWidgetsAfterPassPurchase)
local FFlagRefetchTrialsAfterGamePassPurchaseModule = require(InExperienceShop.Flags.FFlagRefetchTrialsAfterGamePassPurchase)
local FFlagSkipPaymentSessionForPlainRobuxModule = require(InExperienceShop.Flags.FFlagSkipPaymentSessionForPlainRobux)
local FFlagEnablePartialDisplayInExperienceShopModule = require(InExperienceShop.Flags.FFlagEnablePartialDisplayInExperienceShop)
local _ = require(InExperienceShop.Flags.FFlagPromoteRobuxInTopPicks)
local FFlagEnableInExperienceShop = SharedFlagsModule.FFlagEnableInExperienceShop
local FFlagLuaAppEnableNativePurchaseFinishedV2Signals = SharedFlagsModule.FFlagLuaAppEnableNativePurchaseFinishedV2Signals
local FFlagShopRobuxPurchaseCompletionModalModule = require(InExperienceShop.Flags.FFlagShopRobuxPurchaseCompletionModal)
local FIntShopOwnershipFetchMaxAttemptsModule = require(InExperienceShop.Flags.FIntShopOwnershipFetchMaxAttempts)
local MockFetchAllShopDataModule = require(InExperienceShop.Mocks.MockFetchAllShopData)
local MockMultiGetProductInfoModule = require(InExperienceShop.Mocks.MockMultiGetProductInfo)
local MockUserOwnsGamePassModule = require(InExperienceShop.Mocks.MockUserOwnsGamePass)
local MockGamePassTrialAvailabilitiesModule = require(InExperienceShop.Mocks.MockGamePassTrialAvailabilities)
local MockGetPassOwnershipModule = require(InExperienceShop.Mocks.MockGetPassOwnership)
local PromoteBonusRobuxPackageToTopPicksModule = require(InExperienceShop.Api.promoteBonusRobuxPackageToTopPicks)
local BonusPromotionEligibilityModule = require(InExperienceShop.Api.BonusPromotionEligibility)
local SortRobuxPackagesByAmountDescendingModule = require(InExperienceShop.Utils.sortRobuxPackagesByAmountDescending)
local FindTopPicksSectionIndexModule = require(InExperienceShop.Utils.findTopPicksSectionIndex)
local MoveItemToPositionInShopModule = require(InExperienceShop.Utils.moveItemToPositionInShop)
local ParseGamePassTrialRedeemErrorCodeModule = require(InExperienceShop.Utils.parseGamePassTrialRedeemErrorCode)
local FFlagEnableExperienceShopGlobalIconModule = require(InExperienceShop.Flags.FFlagEnableExperienceShopGlobalIcon)
local list = { InExperienceOffersModule.FeatureKeys.RobloxShop }

local function _(p1): boolean
	return type(p1) == "table" and type(p1.categories) == "table" and type(p1.sections) == "table"
end

local _ = function()
	-- upvalues: FFlagEnablePartialDisplayInExperienceShopModule (copy)
	return if typeof(FFlagEnablePartialDisplayInExperienceShopModule) == "function" then FFlagEnablePartialDisplayInExperienceShopModule() else FFlagEnablePartialDisplayInExperienceShopModule
end

return function()
	-- upvalues: CreateSignalFunction (copy), ConstantsModule (copy), FFlagEnableGamePassTrialUnifiedLoggingModule (copy), FFlagLuaAppEnableGamePassFreeTrialsModule (copy), ShopDebugLoggerModule (copy), FFlagRefetchRobuxWidgetAfterPurchaseModule (copy), FFlagShopRobuxPurchaseCompletionModalModule (copy), PioneerInfo (copy), SortRobuxPackagesByAmountDescendingModule (copy), PromoteBonusRobuxPackageToTopPicksModule (copy), FindTopPicksSectionIndexModule (copy), MoveItemToPositionInShopModule (copy), FFlagEnableInExperienceShop (copy), BonusPromotionEligibilityModule (copy), FFlagUseGetGamePassOwnershipApi (copy), Players (copy), PromiseModule (copy), FFlagMockGetGamePassOwnershipModule (copy), MockGetPassOwnershipModule (copy), GetPassOwnershipModule (copy), FFlagShopUseMockUserOwnsGamePassModule (copy), MockUserOwnsGamePassModule (copy), UserOwnsGamePassModule (copy), FFlagShopUseMockGamePassTrialAvailabilitiesModule (copy), MockGamePassTrialAvailabilitiesModule (copy), FetchGamePassTrialAvailabilitiesModule (copy), FFlagRefetchTrialsAfterGamePassPurchaseModule (copy), InExperienceShop (copy), FFlagUseRedeemGamePassFreeTrialApiModule (copy), MarketplaceService (copy), ParseGamePassTrialRedeemErrorCodeModule (copy), FFlagShopUseMockGamePassTrialRedemptionModule (copy), FFlagEnableFreeTrialTopBarChipModule (copy), FFlagCloseShopOnTrialRedemptionModule (copy), RedeemGamePassTrialModule (copy), FFlagEnableExperienceShopGlobalIconModule (copy), FFlagHideOfferNotificationsWhenShopEmpty (copy), InExperienceOffersModule (copy), HasOfferEligibleCategoryModule (copy), FFlagShopUseMockDataModule (copy), FFlagShopUseMockMultiGetProductInfoModule (copy), MockMultiGetProductInfoModule (copy), StreamMultiGetProductInfoModule (copy), LogCounterModule (copy), ProductInfoFailedItemsCounterModule (copy), ErrorsModule (copy), FFlagEnableOffersPrefetch (copy), list (copy), FFlagEnablePartialDisplayInExperienceShopModule (copy), FetchShopWidgetsOnlyModule (copy), MockFetchAllShopDataModule (copy), FetchAllShopDataModule (copy), MultiGetProductInfoModule (copy), FFlagOfferNineDotActivityIndicator (copy), FFlagOfferNotifyOnGlobalIcon (copy), FFlagEnableShopExposureLoggingModule (copy), Parent (copy), FStringExperienceShopLayer1Module (copy), FStringExperienceShopLayer2Module (copy), FFlagEnableShopFlagLinkedExposureLoggingModule (copy), FStringExperienceShopFlagLinkedLayerModule (copy), FetchRobuxWidgetsAfterPurchaseModule (copy), MergeRobuxShopDataModule (copy), FFlagRefetchShopWidgetsAfterPassPurchaseModule (copy), FIntShopOwnershipFetchMaxAttemptsModule (copy), UserOwnsGamePassHttpModule (copy), FFlagSkipPaymentSessionForPlainRobuxModule (copy), FFlagLuaAppEnableNativePurchaseFinishedV2Signals (copy)
	local Signal, Signal2 = CreateSignalFunction({})
	local Signal1, Signal2_1 = CreateSignalFunction({})
	local Signal3, Signal2_2 = CreateSignalFunction(false)
	local Signal4, Signal2_3 = CreateSignalFunction(nil)
	local Signal5, Signal2_4 = CreateSignalFunction(nil)
	local Signal6, Signal2_5 = CreateSignalFunction(false)
	local Signal7, Signal2_6 = CreateSignalFunction(false)
	local Signal8, Signal2_7 = CreateSignalFunction(false)
	local Signal9, Signal2_8 = CreateSignalFunction({})
	local Signal10, Signal2_9 = CreateSignalFunction({ available = {}, active = {}, redeemed = {} })
	local Signal11, Signal2_10 = CreateSignalFunction({})
	local Signal12, Signal2_11 = CreateSignalFunction(ConstantsModule.MIN_COLUMNS)
	local Signal13, Signal2_12 = CreateSignalFunction(nil)
	local t = {}
	local Flag = false
	local Flag1 = false
	local Signal14, Signal2_13 = CreateSignalFunction(if FFlagEnableGamePassTrialUnifiedLoggingModule and FFlagLuaAppEnableGamePassFreeTrialsModule then "pending" else "settled")
	local Flag2 = false
	local v1 = nil
	local v2 = nil
	local v3 = nil
	local t1 = {}
	local Flag3 = false
	
	local function bonusGamePassIdForNativePurchase(p1, p2, p3: number)
		-- upvalues: ShopDebugLoggerModule (upval), FFlagRefetchRobuxWidgetAfterPurchaseModule (upval), v1 (ref), v2 (ref), FFlagShopRobuxPurchaseCompletionModalModule (upval), v3 (ref), PioneerInfo (upval), Signal2_12 (copy)
		if p2 == "" then
			ShopDebugLoggerModule.log("bonusGamePassIdForNativePurchase: skip, empty store SKU")
			
			return
		end
		v1 = if FFlagRefetchRobuxWidgetAfterPurchaseModule and (p1 == nil or p1 == "") then nil else p1
		v2 = p2
		
		if FFlagShopRobuxPurchaseCompletionModalModule then
			v3 = if PioneerInfo.isDaveyBazooka() and p3 ~= nil and p3 > 0 then p3 else nil
			Signal2_12(nil)
		end
		ShopDebugLoggerModule.logLazy(function(): string
			-- upvalues: v1 (upval), p2 (copy)
			return "bonusGamePassIdForNativePurchase: recorded bonusGamePassId=" .. tostring(v1) .. " storeSku=" .. p2
		end)
	end
	
	local Flag4 = false
	local Flag5 = false
	local Flag6 = false
	local Inverted = false
	local Count = 0
	local Count1 = 0
	local Flag7 = false
	local FailedItems = {}
	local WithoutFeaturedPromotionResult = {}
	local Tbl = {}
	local t2 = {}
	local Signal15, Signal2_14 = CreateSignalFunction(false)
	local Signal16, Signal2_15 = CreateSignalFunction(false)
	
	local function _(Key, p1)
		-- upvalues: Tbl (copy), Signal2_10 (copy)
		Tbl[Key] = p1
		Signal2_10(table.clone(Tbl))
	end
	
	local function sortRobuxPackagesInSections(Tbl)
		-- upvalues: SortRobuxPackagesByAmountDescendingModule (upval)
		local Flag = false
		
		for i, value in Tbl do
			local RobuxPackages = value.robuxPackages
			
			if RobuxPackages ~= nil and #RobuxPackages > 1 then
				Flag = true
				break
			end
		end
		if not Flag then
			return Tbl
		end
		local Copy = table.clone(Tbl)
		
		for i, value1 in ipairs(Tbl) do
			local RobuxPackages = value1.robuxPackages
			
			if RobuxPackages ~= nil and #RobuxPackages > 1 then
				Copy[i] = {
					id = value1.id,
					name = value1.name,
					items = value1.items,
					categoryType = value1.categoryType,
					stableCategoryId = value1.stableCategoryId,
					categoryGroup = value1.categoryGroup,
					paymentSessionId = value1.paymentSessionId,
					bonusJwt = value1.bonusJwt,
					robuxPackages = SortRobuxPackagesByAmountDescendingModule(RobuxPackages),
					featuredRobuxPackage = value1.featuredRobuxPackage
				}
			end
		end
		return Copy
	end
	
	local _ = function()
		-- upvalues: PromoteBonusRobuxPackageToTopPicksModule (upval), WithoutFeaturedPromotionResult (ref), Tbl (copy), Signal2_1 (copy), sortRobuxPackagesInSections (copy)
		Signal2_1((sortRobuxPackagesInSections((PromoteBonusRobuxPackageToTopPicksModule.promoteBonusRobuxPackageToTopPicks(WithoutFeaturedPromotionResult, Tbl)))))
	end
	
	local _ = function(p1)
		-- upvalues: FindTopPicksSectionIndexModule (upval), WithoutFeaturedPromotionResult (ref), MoveItemToPositionInShopModule (upval), PromoteBonusRobuxPackageToTopPicksModule (upval), Tbl (copy), Signal2_1 (copy), sortRobuxPackagesInSections (copy)
		local TopPicksSectionIndexModule = FindTopPicksSectionIndexModule(WithoutFeaturedPromotionResult)
		
		if TopPicksSectionIndexModule ~= nil then
			WithoutFeaturedPromotionResult = MoveItemToPositionInShopModule(WithoutFeaturedPromotionResult, TopPicksSectionIndexModule, p1, "GamePass", 1)
		end
		Signal2_1((sortRobuxPackagesInSections((PromoteBonusRobuxPackageToTopPicksModule.promoteBonusRobuxPackageToTopPicks(WithoutFeaturedPromotionResult, Tbl)))))
	end
	
	local function writeOwnership(Key, p1)
		-- upvalues: Signal9 (copy), Signal2_8 (copy), FFlagEnableInExperienceShop (upval), PromoteBonusRobuxPackageToTopPicksModule (upval), WithoutFeaturedPromotionResult (ref), BonusPromotionEligibilityModule (upval), Tbl (copy), Signal2_10 (copy), Signal2_1 (copy), sortRobuxPackagesInSections (copy)
		local Copy = table.clone(Signal9(false))
		Copy[Key] = p1
		Signal2_8(Copy)
		
		if not p1 or not FFlagEnableInExperienceShop then return end
		local FirstBonusRobuxPackage = PromoteBonusRobuxPackageToTopPicksModule.findFirstBonusRobuxPackage(WithoutFeaturedPromotionResult)
		local BonusGamePassId = if FirstBonusRobuxPackage == nil then nil else PromoteBonusRobuxPackageToTopPicksModule.getBonusGamePassId(FirstBonusRobuxPackage)
		
		if BonusGamePassId ~= nil and BonusGamePassId == Key then
			Tbl[Key] = BonusPromotionEligibilityModule.Ineligible
			Signal2_10(table.clone(Tbl))
			Signal2_1((sortRobuxPackagesInSections((PromoteBonusRobuxPackageToTopPicksModule.promoteBonusRobuxPackageToTopPicks(WithoutFeaturedPromotionResult, Tbl)))))
			
			return
		end
	end
	
	local function fetchOwnedGamePass(Number)
		-- upvalues: FFlagUseGetGamePassOwnershipApi (upval), Players (upval), PromiseModule (upval), FFlagMockGetGamePassOwnershipModule (upval), MockGetPassOwnershipModule (upval), GetPassOwnershipModule (upval), FFlagShopUseMockUserOwnsGamePassModule (upval), MockUserOwnsGamePassModule (upval), UserOwnsGamePassModule (upval)
		if FFlagUseGetGamePassOwnershipApi then
			local LocalPlayer = Players.LocalPlayer
			
			return if LocalPlayer == nil then PromiseModule.reject("fetchOwnedGamePass: no LocalPlayer") elseif FFlagMockGetGamePassOwnershipModule then MockGetPassOwnershipModule.getPassOwnership(LocalPlayer, Number) else GetPassOwnershipModule.getPassOwnership(LocalPlayer, Number):andThen(function(Result): boolean
				return Result ~= nil and Result.Owned == true
			end)
		else
			return (if FFlagShopUseMockUserOwnsGamePassModule then MockUserOwnsGamePassModule else UserOwnsGamePassModule)(Number)
		end
	end
	
	local function currentlyOwnsGamePass(p1)
		-- upvalues: PromiseModule (upval), fetchOwnedGamePass (copy)
		local Number: number? = tonumber(p1)
		
		return if Number == nil then PromiseModule.resolve(false) else fetchOwnedGamePass(Number)
	end
	
	local function fetchGamePassOwnership(Key)
		-- upvalues: t (copy), Signal9 (copy), fetchOwnedGamePass (copy), writeOwnership (copy)
		if t[Key] then return end
		if Signal9(false)[Key] ~= nil then return end
		local Number: number? = tonumber(Key)
		
		if Number ~= nil then
			t[Key] = true
			fetchOwnedGamePass(Number):andThen(function(Result)
				-- upvalues: Signal9 (upval), Key (copy), writeOwnership (upval)
				if Signal9(false)[Key] == nil then
					writeOwnership(Key, Result)
					
					return
				end
			end):catch(function(Err)
				-- upvalues: Key (copy)
				warn("[Shop] fetchGamePassOwnership failed", Key, (tostring(Err)))
			end):finally(function()
				-- upvalues: t (upval), Key (copy)
				t[Key] = nil
			end)
			
			return
		end
	end
	
	local Callback = nil
	
	local _ = function()
		-- upvalues: Flag2 (ref), Flag5 (ref), Flag1 (ref), Flag (ref), Callback (ref)
		if Flag2 and Flag5 and not Flag1 and not Flag then
			Callback()
		end
	end
	
	local function reconcileTrials(p1)
		-- upvalues: Signal9 (copy), Signal10 (copy)
		local SignalResult = Signal9(false)
		local Copy = table.clone(p1.available)
		local Copy1 = table.clone(p1.active)
		
		for i in Signal10(false).active do
			if Copy[i] then
				Copy[i] = nil
				Copy1[i] = true
			end
		end
		for i1 in Copy1 do
			if SignalResult[i1] then
				Copy1[i1] = nil
			end
		end
		return {
			available = Copy,
			active = Copy1,
			redeemed = p1.redeemed
		}
	end
	
	Callback = function()
		-- upvalues: FFlagLuaAppEnableGamePassFreeTrialsModule (upval), Flag1 (ref), Flag (ref), Flag2 (ref), FFlagShopUseMockGamePassTrialAvailabilitiesModule (upval), MockGamePassTrialAvailabilitiesModule (upval), FetchGamePassTrialAvailabilitiesModule (upval), FFlagRefetchTrialsAfterGamePassPurchaseModule (upval), reconcileTrials (copy), Signal2_9 (copy), FFlagEnableGamePassTrialUnifiedLoggingModule (upval), Signal2_13 (copy), Flag5 (ref), Callback (ref)
		if not FFlagLuaAppEnableGamePassFreeTrialsModule then return end
		if not Flag1 and not Flag then
			Flag2 = false
			Flag = true;
			(if FFlagShopUseMockGamePassTrialAvailabilitiesModule then MockGamePassTrialAvailabilitiesModule.fetchGamePassTrialAvailabilities else FetchGamePassTrialAvailabilitiesModule.fetchGamePassTrialAvailabilities)(game.GameId):andThen(function(Result)
				-- upvalues: FFlagRefetchTrialsAfterGamePassPurchaseModule (upval), reconcileTrials (upval), Signal2_9 (upval), Flag1 (upval), FFlagEnableGamePassTrialUnifiedLoggingModule (upval), Signal2_13 (upval)
				if FFlagRefetchTrialsAfterGamePassPurchaseModule then
					Result = reconcileTrials(Result)
				end
				Signal2_9(Result)
				Flag1 = true
				
				if FFlagEnableGamePassTrialUnifiedLoggingModule then
					Signal2_13("settled")
				end
			end):catch(function(Err)
				-- upvalues: FFlagEnableGamePassTrialUnifiedLoggingModule (upval), Signal2_13 (upval)
				warn("[Shop] hydrateGamePassTrialAvailabilities failed", if typeof(Err) == "table" and Err.errorMessage ~= nil then Err.errorMessage else Err)
				
				if FFlagEnableGamePassTrialUnifiedLoggingModule then
					Signal2_13("settled")
				end
			end):finally(function()
				-- upvalues: Flag (upval), Flag2 (upval), Flag5 (upval), Flag1 (upval), Callback (upval)
				Flag = false
				
				if Flag2 and Flag5 and not Flag1 and not Flag then
					Callback()
				end
			end)
			
			return
		end
	end
	
	local _ = function(p2): boolean
		-- upvalues: FFlagLuaAppEnableGamePassFreeTrialsModule (upval), FFlagShopUseMockGamePassTrialAvailabilitiesModule (upval), Flag1 (ref), Flag (ref), Signal2_9 (copy), FFlagEnableGamePassTrialUnifiedLoggingModule (upval), Signal2_13 (copy)
		if not FFlagLuaAppEnableGamePassFreeTrialsModule or FFlagShopUseMockGamePassTrialAvailabilitiesModule then
			return false
		end
		local GamePassTrialAvailabilities = p2.gamePassTrialAvailabilities
		
		if GamePassTrialAvailabilities == nil or Flag1 or Flag then
			return false
		end
		Signal2_9(GamePassTrialAvailabilities)
		Flag1 = true
		
		if FFlagEnableGamePassTrialUnifiedLoggingModule then
			Signal2_13("settled")
		end
		return true
	end
	
	local Signal17, Signal2_16 = CreateSignalFunction({})
	local Signal18, Signal2_17 = CreateSignalFunction(nil)
	local Signal19, Signal2_18 = CreateSignalFunction(nil)
	local Signal20, Signal2_19 = CreateSignalFunction(0)
	
	local _ = function(GamePassId, p2)
		-- upvalues: Signal2_17 (copy)
		Signal2_17({
			image = if p2 == nil then "" else p2,
			gamePassId = GamePassId
		})
	end
	
	local _ = function()
		-- upvalues: Signal2_19 (copy), Signal20 (copy)
		Signal2_19(Signal20(false) + 1)
	end
	
	local Signal21, Signal2_20 = CreateSignalFunction(nil)
	
	local function sendTrialEvent(ClickAction, TrialElement, GamePassId, p2, Metadata)
		-- upvalues: InExperienceShop (upval)
		require(InExperienceShop.Analytics.sendGamePassTrialUnifiedEvent).send({
			action = ClickAction,
			elementName = TrialElement,
			itemId = GamePassId,
			shopPageType = p2.shopPageType,
			universeId = p2.universeId,
			trialStatus = p2.trialStatus,
			metadata = Metadata
		})
	end
	
	local _ = function(Key, p2)
		-- upvalues: Signal17 (copy), Signal2_16 (copy)
		local Copy = table.clone(Signal17(false))
		
		if p2 then
			Copy[Key] = true
		else
			Copy[Key] = nil
		end
		Signal2_16(Copy)
	end
	
	local _ = function(p2, StartTime, EndTime)
		-- upvalues: Players (upval), FFlagUseRedeemGamePassFreeTrialApiModule (upval), MarketplaceService (upval)
		local LocalPlayer = Players.LocalPlayer
		
		if LocalPlayer == nil then return end
		local Success, Result = pcall(function()
			-- upvalues: FFlagUseRedeemGamePassFreeTrialApiModule (upval), MarketplaceService (upval), LocalPlayer (copy), p2 (copy), StartTime (copy), EndTime (copy)
			if FFlagUseRedeemGamePassFreeTrialApiModule then
				MarketplaceService:RedeemGamePassFreeTrial(LocalPlayer, p2, StartTime or "", EndTime or "")
				
				return
			else
				MarketplaceService:SignalGamePassFreeTrialRedeemed(LocalPlayer, p2)
			end
		end)
		
		if not Success then
			warn(if FFlagUseRedeemGamePassFreeTrialApiModule then "[Shop] RedeemGamePassFreeTrial failed" else "[Shop] SignalGamePassFreeTrialRedeemed failed", p2, Result)
		end
	end
	
	local function markGamePassTrialActive(GamePassId)
		-- upvalues: Signal10 (copy), Signal2_9 (copy)
		local SignalResult = Signal10(false)
		local Copy = table.clone(SignalResult.available)
		local Copy1 = table.clone(SignalResult.active)
		local Copy2 = table.clone(SignalResult.redeemed or {})
		Copy[GamePassId] = nil
		Copy2[GamePassId] = nil
		Copy1[GamePassId] = true
		Signal2_9({ available = Copy, active = Copy1, redeemed = Copy2 })
	end
	
	local _ = function(p2)
		-- upvalues: ParseGamePassTrialRedeemErrorCodeModule (upval)
		local ParseGamePassTrialRedeemErrorCodeModuleResult = ParseGamePassTrialRedeemErrorCodeModule(p2)
		
		if ParseGamePassTrialRedeemErrorCodeModuleResult ~= nil then
			return ParseGamePassTrialRedeemErrorCodeModuleResult
		end
		if typeof(p2) == "table" then
			local ErrorMessage = p2.errorMessage
			
			if type(ErrorMessage) == "string" then
				return ErrorMessage
			end
			local ResponseCode = p2.responseCode
			
			if ResponseCode ~= nil then
				return (tostring(ResponseCode))
			end
		end
		return (tostring(p2))
	end
	
	local function redeemGamePassTrial(ItemId, PurchaseContext, p2)
		-- upvalues: Signal17 (copy), FFlagShopUseMockGamePassTrialRedemptionModule (upval), FFlagEnableGamePassTrialUnifiedLoggingModule (upval), InExperienceShop (upval), sendTrialEvent (copy), markGamePassTrialActive (copy), FFlagEnableFreeTrialTopBarChipModule (upval), Signal2_17 (copy), FFlagCloseShopOnTrialRedemptionModule (upval), Signal2_19 (copy), Signal20 (copy), FindTopPicksSectionIndexModule (upval), WithoutFeaturedPromotionResult (ref), MoveItemToPositionInShopModule (upval), PromoteBonusRobuxPackageToTopPicksModule (upval), Tbl (copy), Signal2_1 (copy), sortRobuxPackagesInSections (copy), FFlagUseRedeemGamePassFreeTrialApiModule (upval), Players (upval), MarketplaceService (upval), Signal2_16 (copy), RedeemGamePassTrialModule (upval), FetchGamePassTrialAvailabilitiesModule (upval), Signal2_9 (copy), Flag1 (ref), ParseGamePassTrialRedeemErrorCodeModule (upval), FFlagLuaAppEnableGamePassFreeTrialsModule (upval), Signal2_20 (copy), FFlagRefetchTrialsAfterGamePassPurchaseModule (upval), Callback (ref)
		if Signal17(false)[ItemId] then return end
		local PurchaseContext1 = if typeof(PurchaseContext) == "table" then PurchaseContext else {}
		
		if FFlagShopUseMockGamePassTrialRedemptionModule then
			if FFlagEnableGamePassTrialUnifiedLoggingModule then
				local SendGamePassTrialUnifiedEventModule = require(InExperienceShop.Analytics.sendGamePassTrialUnifiedEvent)
				sendTrialEvent(SendGamePassTrialUnifiedEventModule.clickAction, SendGamePassTrialUnifiedEventModule.trialElement, ItemId, PurchaseContext1)
				sendTrialEvent(SendGamePassTrialUnifiedEventModule.successAction, SendGamePassTrialUnifiedEventModule.trialElement, ItemId, PurchaseContext1, { latencyMs = 0 })
			end
			markGamePassTrialActive(ItemId)
			
			if FFlagEnableFreeTrialTopBarChipModule then
				Signal2_17({
					image = if p2 == nil then "" else p2,
					gamePassId = ItemId
				})
			end
			if FFlagCloseShopOnTrialRedemptionModule then
				Signal2_19(Signal20(false) + 1)
			end
			local TopPicksSectionIndexModule = FindTopPicksSectionIndexModule(WithoutFeaturedPromotionResult)
			
			if TopPicksSectionIndexModule ~= nil then
				WithoutFeaturedPromotionResult = MoveItemToPositionInShopModule(WithoutFeaturedPromotionResult, TopPicksSectionIndexModule, ItemId, "GamePass", 1)
			end
			Signal2_1((sortRobuxPackagesInSections((PromoteBonusRobuxPackageToTopPicksModule.promoteBonusRobuxPackageToTopPicks(WithoutFeaturedPromotionResult, Tbl)))))
			local Number1: number? = tonumber(ItemId)
			
			if Number1 ~= nil then
				local IsoDate = nil
				local IsoDate1 = nil
				
				if FFlagUseRedeemGamePassFreeTrialApiModule then
					local UnixTimestamp: number = DateTime.now().UnixTimestamp
					IsoDate = DateTime.fromUnixTimestamp(UnixTimestamp):ToIsoDate()
					IsoDate1 = DateTime.fromUnixTimestamp(UnixTimestamp + 300):ToIsoDate()
				end
				local LocalPlayer = Players.LocalPlayer
				
				if LocalPlayer == nil then return end
				local Success, Result = pcall(function()
					-- upvalues: FFlagUseRedeemGamePassFreeTrialApiModule (upval), MarketplaceService (upval), LocalPlayer (copy), Number1 (copy), IsoDate (copy), IsoDate1 (copy)
					if FFlagUseRedeemGamePassFreeTrialApiModule then
						MarketplaceService:RedeemGamePassFreeTrial(LocalPlayer, Number1, IsoDate or "", IsoDate1 or "")
						
						return
					else
						MarketplaceService:SignalGamePassFreeTrialRedeemed(LocalPlayer, Number1)
					end
				end)
				
				if not Success then
					warn(if FFlagUseRedeemGamePassFreeTrialApiModule then "[Shop] RedeemGamePassFreeTrial failed" else "[Shop] SignalGamePassFreeTrialRedeemed failed", Number1, Result)
				end
			end
			return
		else
			local Number: number? = tonumber(ItemId)
			
			if Number == nil then
				warn("[Shop] redeemGamePassTrial skipped, gamePassId is not numeric", ItemId)
				
				return
			end
			local Flag = false
			local ClockTime = 0
			
			if FFlagEnableGamePassTrialUnifiedLoggingModule then
				local SendGamePassTrialUnifiedEventModule = require(InExperienceShop.Analytics.sendGamePassTrialUnifiedEvent)
				Flag = true
				ClockTime = os.clock()
				sendTrialEvent(SendGamePassTrialUnifiedEventModule.clickAction, SendGamePassTrialUnifiedEventModule.trialElement, ItemId, PurchaseContext1)
			end
			local Copy = table.clone(Signal17(false))
			Copy[ItemId] = true
			Signal2_16(Copy)
			local Flag2 = false
			RedeemGamePassTrialModule.redeemGamePassTrial(Number):andThen(function(Result)
				-- upvalues: Flag2 (ref), Flag (ref), InExperienceShop (upval), ClockTime (ref), sendTrialEvent (upval), ItemId (copy), PurchaseContext1 (copy), FFlagEnableFreeTrialTopBarChipModule (upval), p2 (copy), Signal2_17 (upval), FFlagCloseShopOnTrialRedemptionModule (upval), Signal2_19 (upval), Signal20 (upval), FindTopPicksSectionIndexModule (upval), WithoutFeaturedPromotionResult (upval), MoveItemToPositionInShopModule (upval), PromoteBonusRobuxPackageToTopPicksModule (upval), Tbl (upval), Signal2_1 (upval), sortRobuxPackagesInSections (upval), FFlagUseRedeemGamePassFreeTrialApiModule (upval), Number (copy), Players (upval), MarketplaceService (upval), FetchGamePassTrialAvailabilitiesModule (upval)
				Flag2 = true
				
				if Flag then
					local SendGamePassTrialUnifiedEventModule = require(InExperienceShop.Analytics.sendGamePassTrialUnifiedEvent)
					sendTrialEvent(SendGamePassTrialUnifiedEventModule.successAction, SendGamePassTrialUnifiedEventModule.trialElement, ItemId, PurchaseContext1, { latencyMs = math.floor((os.clock() - ClockTime) * 1000) })
				end
				if FFlagEnableFreeTrialTopBarChipModule then
					Signal2_17({
						image = if p2 == nil then "" else p2,
						gamePassId = ItemId
					})
				end
				if FFlagCloseShopOnTrialRedemptionModule then
					Signal2_19(Signal20(false) + 1)
				end
				local TopPicksSectionIndexModule = FindTopPicksSectionIndexModule(WithoutFeaturedPromotionResult)
				
				if TopPicksSectionIndexModule ~= nil then
					WithoutFeaturedPromotionResult = MoveItemToPositionInShopModule(WithoutFeaturedPromotionResult, TopPicksSectionIndexModule, ItemId, "GamePass", 1)
				end
				Signal2_1((sortRobuxPackagesInSections((PromoteBonusRobuxPackageToTopPicksModule.promoteBonusRobuxPackageToTopPicks(WithoutFeaturedPromotionResult, Tbl)))))
				local StartTime = nil
				local EndTime = nil
				
				if FFlagUseRedeemGamePassFreeTrialApiModule then
					StartTime = if typeof(Result) == "table" and type(Result.startTime) == "string" then Result.startTime else ""
					EndTime = if typeof(Result) == "table" and type(Result.endTime) == "string" then Result.endTime else ""
				end
				local LocalPlayer = Players.LocalPlayer
				
				if LocalPlayer ~= nil then
					local Success, Result1 = pcall(function()
						-- upvalues: FFlagUseRedeemGamePassFreeTrialApiModule (upval), MarketplaceService (upval), LocalPlayer (copy), Number (copy), StartTime (copy), EndTime (copy)
						if FFlagUseRedeemGamePassFreeTrialApiModule then
							MarketplaceService:RedeemGamePassFreeTrial(LocalPlayer, Number, StartTime or "", EndTime or "")
							
							return
						else
							MarketplaceService:SignalGamePassFreeTrialRedeemed(LocalPlayer, Number)
						end
					end)
					
					if not Success then
						warn(if FFlagUseRedeemGamePassFreeTrialApiModule then "[Shop] RedeemGamePassFreeTrial failed" else "[Shop] SignalGamePassFreeTrialRedeemed failed", Number, Result1)
					end
				end
				return FetchGamePassTrialAvailabilitiesModule.fetchGamePassTrialAvailabilities(game.GameId)
			end):andThen(function(Result)
				-- upvalues: Signal2_9 (upval), Flag1 (upval), ItemId (copy), markGamePassTrialActive (upval)
				Signal2_9(Result)
				Flag1 = true
				
				if Result.available[ItemId] then
					markGamePassTrialActive(ItemId)
				end
			end):catch(function(Err)
				-- upvalues: ItemId (copy), Flag2 (ref), markGamePassTrialActive (upval), Flag (ref), InExperienceShop (upval), ClockTime (ref), sendTrialEvent (upval), PurchaseContext1 (copy), ParseGamePassTrialRedeemErrorCodeModule (upval), FFlagLuaAppEnableGamePassFreeTrialsModule (upval), Signal2_20 (upval), PurchaseContext (copy), FFlagRefetchTrialsAfterGamePassPurchaseModule (upval), Flag1 (upval), Callback (upval)
				warn("[Shop] redeemGamePassTrial failed", ItemId, (tostring(Err)))
				
				if Flag2 then
					markGamePassTrialActive(ItemId)
				elseif Flag then
					local SendGamePassTrialUnifiedEventModule = require(InExperienceShop.Analytics.sendGamePassTrialUnifiedEvent)
					local FailureAction = SendGamePassTrialUnifiedEventModule.failureAction
					local TrialElement = SendGamePassTrialUnifiedEventModule.trialElement
					local config = { latencyMs = math.floor((os.clock() - ClockTime) * 1000) }
					local ParseGamePassTrialRedeemErrorCodeModuleResult = ParseGamePassTrialRedeemErrorCodeModule(Err)
					local FailureReason = nil
					repeat
						if ParseGamePassTrialRedeemErrorCodeModuleResult ~= nil then
							FailureReason = ParseGamePassTrialRedeemErrorCodeModuleResult
							break
						end
						if typeof(Err) == "table" then
							local ErrorMessage = Err.errorMessage
							
							if type(ErrorMessage) == "string" then
								FailureReason = ErrorMessage
								break
							end
							local ResponseCode = Err.responseCode
							
							if ResponseCode ~= nil then
								FailureReason = tostring(ResponseCode)
								break
							end
						end
						FailureReason = tostring(Err)
					until true
					config.failureReason = FailureReason
					sendTrialEvent(FailureAction, TrialElement, ItemId, PurchaseContext1, config)
				end
				if FFlagLuaAppEnableGamePassFreeTrialsModule and not Flag2 then
					Signal2_20({
						gamePassId = ItemId,
						errorCode = ParseGamePassTrialRedeemErrorCodeModule(Err),
						purchaseContext = PurchaseContext
					})
				end
				if FFlagRefetchTrialsAfterGamePassPurchaseModule and not Flag2 then
					Flag1 = false
					Callback()
				end
			end):finally(function()
				-- upvalues: ItemId (copy), Signal17 (upval), Signal2_16 (upval)
				local Copy = table.clone(Signal17(false))
				Copy[ItemId] = nil
				Signal2_16(Copy)
			end)
		end
	end
	
	local function fetchBonusGamePassOwnershipForPromotionId(Key)
		-- upvalues: FFlagRefetchRobuxWidgetAfterPurchaseModule (upval), t1 (copy), ShopDebugLoggerModule (upval), t2 (copy), BonusPromotionEligibilityModule (upval), Tbl (copy), Signal2_10 (copy), PromoteBonusRobuxPackageToTopPicksModule (upval), WithoutFeaturedPromotionResult (ref), Signal2_1 (copy), sortRobuxPackagesInSections (copy), fetchOwnedGamePass (copy), Signal9 (copy), writeOwnership (copy)
		if FFlagRefetchRobuxWidgetAfterPurchaseModule and t1[Key] then
			ShopDebugLoggerModule.logLazy(function(): string
				-- upvalues: Key (copy)
				return "fetchBonusGamePassOwnershipForPromotion: skip, poll in flight itemId=" .. Key
			end)
			
			return
		end
		if t2[Key] then return end
		Tbl[Key] = BonusPromotionEligibilityModule.Unknown
		Signal2_10(table.clone(Tbl))
		Signal2_1((sortRobuxPackagesInSections((PromoteBonusRobuxPackageToTopPicksModule.promoteBonusRobuxPackageToTopPicks(WithoutFeaturedPromotionResult, Tbl)))))
		local Number: number? = tonumber(Key)
		
		if Number == nil then
			Tbl[Key] = BonusPromotionEligibilityModule.Ineligible
			Signal2_10(table.clone(Tbl))
			Signal2_1((sortRobuxPackagesInSections((PromoteBonusRobuxPackageToTopPicksModule.promoteBonusRobuxPackageToTopPicks(WithoutFeaturedPromotionResult, Tbl)))))
			
			return
		else
			t2[Key] = true
			fetchOwnedGamePass(Number):andThen(function(Result)
				-- upvalues: Key (copy), BonusPromotionEligibilityModule (upval), Tbl (upval), Signal2_10 (upval), Signal9 (upval), writeOwnership (upval), PromoteBonusRobuxPackageToTopPicksModule (upval), WithoutFeaturedPromotionResult (upval), Signal2_1 (upval), sortRobuxPackagesInSections (upval)
				Tbl[Key] = if Result then BonusPromotionEligibilityModule.Ineligible else BonusPromotionEligibilityModule.Eligible
				Signal2_10(table.clone(Tbl))
				
				if Signal9(false)[Key] == nil then
					writeOwnership(Key, Result)
				end
				Signal2_1((sortRobuxPackagesInSections((PromoteBonusRobuxPackageToTopPicksModule.promoteBonusRobuxPackageToTopPicks(WithoutFeaturedPromotionResult, Tbl)))))
			end):catch(function(Err)
				-- upvalues: Key (copy), BonusPromotionEligibilityModule (upval), Tbl (upval), Signal2_10 (upval), PromoteBonusRobuxPackageToTopPicksModule (upval), WithoutFeaturedPromotionResult (upval), Signal2_1 (upval), sortRobuxPackagesInSections (upval)
				warn("[Shop] fetchBonusGamePassOwnershipForPromotion failed", Key, (tostring(Err)))
				Tbl[Key] = BonusPromotionEligibilityModule.Ineligible
				Signal2_10(table.clone(Tbl))
				Signal2_1((sortRobuxPackagesInSections((PromoteBonusRobuxPackageToTopPicksModule.promoteBonusRobuxPackageToTopPicks(WithoutFeaturedPromotionResult, Tbl)))))
			end):finally(function()
				-- upvalues: t2 (upval), Key (copy)
				t2[Key] = nil
			end)
		end
	end
	
	local function fetchBonusGamePassOwnershipForPromotion(WithoutFeaturedPromotionResult)
		-- upvalues: FFlagEnableInExperienceShop (upval), PromoteBonusRobuxPackageToTopPicksModule (upval), fetchBonusGamePassOwnershipForPromotionId (copy)
		if not FFlagEnableInExperienceShop then return end
		local FirstBonusRobuxPackage = PromoteBonusRobuxPackageToTopPicksModule.findFirstBonusRobuxPackage(WithoutFeaturedPromotionResult)
		local BonusGamePassId = if FirstBonusRobuxPackage == nil then nil else PromoteBonusRobuxPackageToTopPicksModule.getBonusGamePassId(FirstBonusRobuxPackage)
		local T = if BonusGamePassId == nil then {} else { BonusGamePassId }
		for _, value in T do
			fetchBonusGamePassOwnershipForPromotionId(value)
		end
	end
	
	local _ = function(p2)
		-- upvalues: WithoutFeaturedPromotionResult (ref), PromoteBonusRobuxPackageToTopPicksModule (upval), Tbl (copy), Signal2_1 (copy), sortRobuxPackagesInSections (copy), fetchBonusGamePassOwnershipForPromotion (copy)
		WithoutFeaturedPromotionResult = PromoteBonusRobuxPackageToTopPicksModule.withoutFeaturedPromotion(p2)
		Signal2_1((sortRobuxPackagesInSections((PromoteBonusRobuxPackageToTopPicksModule.promoteBonusRobuxPackageToTopPicks(WithoutFeaturedPromotionResult, Tbl)))))
		fetchBonusGamePassOwnershipForPromotion(WithoutFeaturedPromotionResult)
	end
	
	local _ = function(p2)
		-- upvalues: Signal2_7 (copy), FFlagEnableExperienceShopGlobalIconModule (upval), Signal2_4 (copy), Signal2_5 (copy), Signal2_6 (copy)
		Signal2_7(p2.notificationFreeTrialTopBarChip == true)
		
		if FFlagEnableExperienceShopGlobalIconModule then
			local Metadata = p2.metadata
			Signal2_4(Metadata)
			Signal2_5((if Metadata == nil then nil else Metadata.inExperienceGlobalIconEnabled) == "true")
			Signal2_6(Metadata ~= nil and Metadata.newOffers == true)
		end
	end
	
	local _ = function(p2)
		-- upvalues: FFlagHideOfferNotificationsWhenShopEmpty (upval), InExperienceOffersModule (upval), HasOfferEligibleCategoryModule (upval)
		if FFlagHideOfferNotificationsWhenShopEmpty then
			InExperienceOffersModule.getOffersStore(false).setShopHasItems(HasOfferEligibleCategoryModule(p2.categories))
		end
	end
	
	local function buildProductInfoRequestsForHydration(WithoutFeaturedPromotionResult, FailedItems)
		-- upvalues: InExperienceShop (upval), FFlagEnableInExperienceShop (upval)
		local RefreshShopItemsModule = require(InExperienceShop.Api.refreshShopItems)
		local HydrateRobuxBonusItemsModule = require(InExperienceShop.Api.hydrateRobuxBonusItems)
		local RequestsFromSections = RefreshShopItemsModule.buildRequestsFromSections(WithoutFeaturedPromotionResult)
		
		if FFlagEnableInExperienceShop then
			HydrateRobuxBonusItemsModule.appendBonusItemRequests(RequestsFromSections, WithoutFeaturedPromotionResult)
		end
		RefreshShopItemsModule.appendFailedItemRequests(RequestsFromSections, FailedItems)
		
		return RequestsFromSections
	end
	
	local function applyStreamingProductInfoResult(p2, p3, List)
		-- upvalues: InExperienceShop (upval), FFlagEnableInExperienceShop (upval)
		local RefreshShopItemsModule = require(InExperienceShop.Api.refreshShopItems)
		local HydrateRobuxBonusItemsModule = require(InExperienceShop.Api.hydrateRobuxBonusItems)
		local MakeRequestKeyFunction = require(InExperienceShop.Api.shopItemMapping).makeRequestKey
		local RequestKey = MakeRequestKeyFunction(p3.request.id, p3.request.infoType)
		local List1 = {}
		local List2 = {}
		
		for _, value in List do
			if MakeRequestKeyFunction(value.id, value.infoType) == RequestKey then
				table.insert(List1, value)
			else
				table.insert(List2, value)
			end
		end
		local MergeProductInfoIntoSectionsResult = RefreshShopItemsModule.mergeProductInfoIntoSections(p2, { p3 })
		local InsertRecoveredItemsIntoSectionsResult, InsertRecoveredItemsIntoSectionsResult2 = RefreshShopItemsModule.insertRecoveredItemsIntoSections(if FFlagEnableInExperienceShop then HydrateRobuxBonusItemsModule.mergeBonusItemDetailsIntoSections(MergeProductInfoIntoSectionsResult, { p3 }) else MergeProductInfoIntoSectionsResult, { p3 }, List1)
		
		for _, value1 in InsertRecoveredItemsIntoSectionsResult2 do
			table.insert(List2, value1)
		end
		return InsertRecoveredItemsIntoSectionsResult, List2
	end
	
	local function routeStreamMultiGetProductInfo(p4, OnResult)
		-- upvalues: FFlagShopUseMockDataModule (upval), FFlagShopUseMockMultiGetProductInfoModule (upval), MockMultiGetProductInfoModule (upval), StreamMultiGetProductInfoModule (upval)
		return if FFlagShopUseMockDataModule and FFlagShopUseMockMultiGetProductInfoModule then MockMultiGetProductInfoModule.streamMultiGetProductInfo(p4, { onResult = OnResult }, 0) else StreamMultiGetProductInfoModule(p4, { onResult = OnResult })
	end
	
	local function streamProductInfoIntoSections(WithoutFeaturedPromotionResult1, RequestsFromSections, FailedItems1, Callback: (any) -> ())
		-- upvalues: Flag7 (ref), Count1 (ref), WithoutFeaturedPromotionResult (ref), PromoteBonusRobuxPackageToTopPicksModule (upval), Tbl (copy), Signal2_1 (copy), sortRobuxPackagesInSections (copy), fetchBonusGamePassOwnershipForPromotion (copy), routeStreamMultiGetProductInfo (copy), applyStreamingProductInfoResult (copy), FailedItems (ref), LogCounterModule (upval), ProductInfoFailedItemsCounterModule (upval)
		if #RequestsFromSections ~= 0 then
			Flag7 = true
			local WithoutFeaturedPromotionResult2 = WithoutFeaturedPromotionResult1
			local FailedItems2 = FailedItems1
			local v4 = nil
			local Flag = false
			local Count = Count1
			
			local function flushPendingSections()
				-- upvalues: Flag (ref), v4 (ref), Count (copy), Count1 (upval), WithoutFeaturedPromotionResult (upval), PromoteBonusRobuxPackageToTopPicksModule (upval), Tbl (upval), Signal2_1 (upval), sortRobuxPackagesInSections (upval), fetchBonusGamePassOwnershipForPromotion (upval)
				Flag = false
				
				if v4 ~= nil and Count == Count1 then
					WithoutFeaturedPromotionResult = PromoteBonusRobuxPackageToTopPicksModule.withoutFeaturedPromotion(v4)
					Signal2_1((sortRobuxPackagesInSections((PromoteBonusRobuxPackageToTopPicksModule.promoteBonusRobuxPackageToTopPicks(WithoutFeaturedPromotionResult, Tbl)))))
					fetchBonusGamePassOwnershipForPromotion(WithoutFeaturedPromotionResult)
				end
				v4 = nil
			end
			
			local function _(p4)
				-- upvalues: v4 (ref), Flag (ref), flushPendingSections (copy)
				v4 = p4
				
				if not Flag then
					Flag = true
					task.delay(0.05, flushPendingSections)
					
					return
				end
			end
			
			routeStreamMultiGetProductInfo(RequestsFromSections, function(p4)
				-- upvalues: WithoutFeaturedPromotionResult2 (ref), FailedItems2 (ref), applyStreamingProductInfoResult (upval), v4 (ref), Flag (ref), flushPendingSections (copy)
				WithoutFeaturedPromotionResult2, FailedItems2 = applyStreamingProductInfoResult(WithoutFeaturedPromotionResult2, p4, FailedItems2)
				v4 = WithoutFeaturedPromotionResult2
				
				if not Flag then
					Flag = true
					task.delay(0.05, flushPendingSections)
					
					return
				end
			end):andThen(function(_)
				-- upvalues: Flag (ref), v4 (ref), Count (copy), Count1 (upval), WithoutFeaturedPromotionResult (upval), PromoteBonusRobuxPackageToTopPicksModule (upval), Tbl (upval), Signal2_1 (upval), sortRobuxPackagesInSections (upval), fetchBonusGamePassOwnershipForPromotion (upval), Flag7 (upval), Callback (copy), FailedItems (upval), WithoutFeaturedPromotionResult2 (ref), FailedItems2 (ref), LogCounterModule (upval), ProductInfoFailedItemsCounterModule (upval)
				Flag = false
				
				if v4 ~= nil and Count == Count1 then
					WithoutFeaturedPromotionResult = PromoteBonusRobuxPackageToTopPicksModule.withoutFeaturedPromotion(v4)
					Signal2_1((sortRobuxPackagesInSections((PromoteBonusRobuxPackageToTopPicksModule.promoteBonusRobuxPackageToTopPicks(WithoutFeaturedPromotionResult, Tbl)))))
					fetchBonusGamePassOwnershipForPromotion(WithoutFeaturedPromotionResult)
				end
				v4 = nil
				
				if Count == Count1 then
					WithoutFeaturedPromotionResult = PromoteBonusRobuxPackageToTopPicksModule.withoutFeaturedPromotion(WithoutFeaturedPromotionResult2)
					Signal2_1((sortRobuxPackagesInSections((PromoteBonusRobuxPackageToTopPicksModule.promoteBonusRobuxPackageToTopPicks(WithoutFeaturedPromotionResult, Tbl)))))
					fetchBonusGamePassOwnershipForPromotion(WithoutFeaturedPromotionResult)
					FailedItems = FailedItems2
					
					if #FailedItems2 > 0 then
						LogCounterModule(ProductInfoFailedItemsCounterModule, #FailedItems2)
					end
					Flag7 = false
					
					if Callback then
						Callback(FailedItems2)
					end
					return
				else
					Flag7 = false
					
					if Callback then
						Callback(FailedItems)
					end
				end
			end):catch(function(Err)
				-- upvalues: Flag (ref), v4 (ref), Count (copy), Count1 (upval), WithoutFeaturedPromotionResult (upval), PromoteBonusRobuxPackageToTopPicksModule (upval), Tbl (upval), Signal2_1 (upval), sortRobuxPackagesInSections (upval), fetchBonusGamePassOwnershipForPromotion (upval), Flag7 (upval), Callback (copy), FailedItems2 (ref)
				warn("[Shop] streamProductInfoIntoSections failed", (tostring(Err)))
				Flag = false
				
				if v4 ~= nil and Count == Count1 then
					WithoutFeaturedPromotionResult = PromoteBonusRobuxPackageToTopPicksModule.withoutFeaturedPromotion(v4)
					Signal2_1((sortRobuxPackagesInSections((PromoteBonusRobuxPackageToTopPicksModule.promoteBonusRobuxPackageToTopPicks(WithoutFeaturedPromotionResult, Tbl)))))
					fetchBonusGamePassOwnershipForPromotion(WithoutFeaturedPromotionResult)
				end
				v4 = nil
				Flag7 = false
				
				if Callback then
					Callback(FailedItems2)
				end
			end)
			
			return
		elseif Callback then
			Callback(FailedItems1)
		end
	end
	
	local _ = function(Count1)
		-- upvalues: Flag5 (ref), Count (ref), Inverted (ref)
		Flag5 = Count1 == Count
		Inverted = not Flag5
	end
	
	local function isFailedItemOnScreen(FailedItems): boolean
		-- upvalues: WithoutFeaturedPromotionResult (ref)
		if FailedItems == nil or #FailedItems == 0 then
			return false
		end
		local t = {}
		
		for _, value in WithoutFeaturedPromotionResult do
			for _, item in value.items do
				t[`{item.itemType}:{item.id}`] = true
			end
		end
		for _, failedItem in FailedItems do
			if t[`{failedItem.itemType}:{failedItem.id}`] then
				return true
			end
		end
		return false
	end
	
	local function runShopFetch(Callback2, Callback1, p4)
		-- upvalues: Flag5 (ref), Flag4 (ref), Inverted (ref), Count (ref), Signal2_2 (copy), Signal2_3 (copy), FFlagShopUseMockDataModule (upval), ErrorsModule (upval), isFailedItemOnScreen (copy), Count1 (ref), Signal2 (copy), WithoutFeaturedPromotionResult (ref), PromoteBonusRobuxPackageToTopPicksModule (upval), Tbl (copy), Signal2_1 (copy), sortRobuxPackagesInSections (copy), fetchBonusGamePassOwnershipForPromotion (copy), Signal2_7 (copy), FFlagEnableExperienceShopGlobalIconModule (upval), Signal2_4 (copy), Signal2_5 (copy), Signal2_6 (copy), FFlagHideOfferNotificationsWhenShopEmpty (upval), InExperienceOffersModule (upval), HasOfferEligibleCategoryModule (upval), FailedItems (ref), FFlagLuaAppEnableGamePassFreeTrialsModule (upval), FFlagShopUseMockGamePassTrialAvailabilitiesModule (upval), Flag1 (ref), Flag (ref), Signal2_9 (copy), FFlagEnableGamePassTrialUnifiedLoggingModule (upval), Signal2_13 (copy), Callback (ref), FFlagEnableOffersPrefetch (upval), list (upval)
		if Flag5 or Flag4 then return end
		Flag4 = true
		local Inverted1 = Inverted
		local Count2 = Count
		
		if not Inverted1 then
			Signal2_2(true)
			Signal2_3(nil)
		end;
		(if FFlagShopUseMockDataModule then Callback1() else Callback2()):andThen(function(Result)
			-- upvalues: ErrorsModule (upval), p4 (copy), Inverted1 (copy), isFailedItemOnScreen (upval), Flag4 (upval), Count1 (upval), Signal2 (upval), WithoutFeaturedPromotionResult (upval), PromoteBonusRobuxPackageToTopPicksModule (upval), Tbl (upval), Signal2_1 (upval), sortRobuxPackagesInSections (upval), fetchBonusGamePassOwnershipForPromotion (upval), Signal2_7 (upval), FFlagEnableExperienceShopGlobalIconModule (upval), Signal2_4 (upval), Signal2_5 (upval), Signal2_6 (upval), FFlagHideOfferNotificationsWhenShopEmpty (upval), InExperienceOffersModule (upval), HasOfferEligibleCategoryModule (upval), FailedItems (upval), Signal2_2 (upval), Count2 (copy), Flag5 (upval), Count (upval), Inverted (upval), FFlagLuaAppEnableGamePassFreeTrialsModule (upval), FFlagShopUseMockGamePassTrialAvailabilitiesModule (upval), Flag1 (upval), Flag (upval), Signal2_9 (upval), FFlagEnableGamePassTrialUnifiedLoggingModule (upval), Signal2_13 (upval), Callback (upval), FFlagEnableOffersPrefetch (upval), list (upval)
			if type(Result) ~= "table" or (type(Result.categories) ~= "table" or type(Result.sections) ~= "table") then
				return ErrorsModule.rejectSchema(string.format("createInExperienceShopStore: %s payload missing categories/sections", p4), Result)
			end
			if Inverted1 and isFailedItemOnScreen(Result.failedItems) then
				warn("[Shop] stale widget refetch missing on-screen items", #Result.failedItems)
				Flag4 = false
				
				return
			end
			Count1 += 1
			Signal2(Result.categories)
			WithoutFeaturedPromotionResult = PromoteBonusRobuxPackageToTopPicksModule.withoutFeaturedPromotion(Result.sections)
			Signal2_1((sortRobuxPackagesInSections((PromoteBonusRobuxPackageToTopPicksModule.promoteBonusRobuxPackageToTopPicks(WithoutFeaturedPromotionResult, Tbl)))))
			fetchBonusGamePassOwnershipForPromotion(WithoutFeaturedPromotionResult)
			Signal2_7(Result.notificationFreeTrialTopBarChip == true)
			
			if FFlagEnableExperienceShopGlobalIconModule then
				local Metadata = Result.metadata
				Signal2_4(Metadata)
				Signal2_5((if Metadata == nil then nil else Metadata.inExperienceGlobalIconEnabled) == "true")
				Signal2_6(Metadata ~= nil and Metadata.newOffers == true)
			end
			if FFlagHideOfferNotificationsWhenShopEmpty then
				InExperienceOffersModule.getOffersStore(false).setShopHasItems(HasOfferEligibleCategoryModule(Result.categories))
			end
			FailedItems = Result.failedItems or {}
			Signal2_2(false)
			Flag4 = false
			Flag5 = Count2 == Count
			Inverted = not Flag5
			local Flag2 = nil
			
			if FFlagLuaAppEnableGamePassFreeTrialsModule and not FFlagShopUseMockGamePassTrialAvailabilitiesModule then
				local GamePassTrialAvailabilities = Result.gamePassTrialAvailabilities
				
				if GamePassTrialAvailabilities == nil or Flag1 or Flag then
					Flag2 = false
				else
					Signal2_9(GamePassTrialAvailabilities)
					Flag1 = true
					
					if FFlagEnableGamePassTrialUnifiedLoggingModule then
						Signal2_13("settled")
					end
					Flag2 = true
				end
			else
				Flag2 = false
			end
			if not Flag2 then
				Callback()
			end
			if not FFlagEnableOffersPrefetch then
				InExperienceOffersModule.getOffersStore(false).fetchOffers(list)
			end
		end):catch(function(Err)
			-- upvalues: Inverted1 (copy), Flag4 (upval), Signal2_3 (upval), Signal2 (upval), Signal2_1 (upval), FailedItems (upval), Signal2_2 (upval)
			if Inverted1 then
				warn("[Shop] stale widget refetch failed", (tostring(Err)))
				Flag4 = false
				
				return
			else
				Signal2_3(Err)
				Signal2({})
				Signal2_1({})
				FailedItems = {}
				Signal2_2(false)
				Flag4 = false
			end
		end)
	end
	
	local function runPartialDisplayShopFetch(Callback2, Callback1, p4)
		-- upvalues: Flag5 (ref), Flag4 (ref), Count (ref), Signal2_2 (copy), Signal2_3 (copy), FFlagShopUseMockDataModule (upval), ErrorsModule (upval), Signal2 (copy), WithoutFeaturedPromotionResult (ref), PromoteBonusRobuxPackageToTopPicksModule (upval), Tbl (copy), Signal2_1 (copy), sortRobuxPackagesInSections (copy), fetchBonusGamePassOwnershipForPromotion (copy), Signal2_7 (copy), FFlagEnableExperienceShopGlobalIconModule (upval), Signal2_4 (copy), Signal2_5 (copy), Signal2_6 (copy), FFlagHideOfferNotificationsWhenShopEmpty (upval), InExperienceOffersModule (upval), HasOfferEligibleCategoryModule (upval), FailedItems (ref), Inverted (ref), FFlagLuaAppEnableGamePassFreeTrialsModule (upval), FFlagShopUseMockGamePassTrialAvailabilitiesModule (upval), Flag1 (ref), Flag (ref), Signal2_9 (copy), FFlagEnableGamePassTrialUnifiedLoggingModule (upval), Signal2_13 (copy), Callback (ref), FFlagEnableOffersPrefetch (upval), list (upval), buildProductInfoRequestsForHydration (copy), streamProductInfoIntoSections (copy)
		if not Flag5 and not Flag4 then
			Flag4 = true
			local Count1 = Count
			Signal2_2(true)
			Signal2_3(nil);
			(if FFlagShopUseMockDataModule then Callback1() else Callback2()):andThen(function(Result)
				-- upvalues: ErrorsModule (upval), p4 (copy), Signal2 (upval), WithoutFeaturedPromotionResult (upval), PromoteBonusRobuxPackageToTopPicksModule (upval), Tbl (upval), Signal2_1 (upval), sortRobuxPackagesInSections (upval), fetchBonusGamePassOwnershipForPromotion (upval), Signal2_7 (upval), FFlagEnableExperienceShopGlobalIconModule (upval), Signal2_4 (upval), Signal2_5 (upval), Signal2_6 (upval), FFlagHideOfferNotificationsWhenShopEmpty (upval), InExperienceOffersModule (upval), HasOfferEligibleCategoryModule (upval), FailedItems (upval), Signal2_2 (upval), Flag4 (upval), Count1 (copy), Flag5 (upval), Count (upval), Inverted (upval), FFlagLuaAppEnableGamePassFreeTrialsModule (upval), FFlagShopUseMockGamePassTrialAvailabilitiesModule (upval), Flag1 (upval), Flag (upval), Signal2_9 (upval), FFlagEnableGamePassTrialUnifiedLoggingModule (upval), Signal2_13 (upval), Callback (upval), FFlagEnableOffersPrefetch (upval), list (upval), buildProductInfoRequestsForHydration (upval), streamProductInfoIntoSections (upval)
				if type(Result) ~= "table" or (type(Result.categories) ~= "table" or type(Result.sections) ~= "table") then
					return ErrorsModule.rejectSchema(string.format("createInExperienceShopStore: %s payload missing categories/sections", p4), Result)
				end
				Signal2(Result.categories)
				WithoutFeaturedPromotionResult = PromoteBonusRobuxPackageToTopPicksModule.withoutFeaturedPromotion(Result.sections)
				Signal2_1((sortRobuxPackagesInSections((PromoteBonusRobuxPackageToTopPicksModule.promoteBonusRobuxPackageToTopPicks(WithoutFeaturedPromotionResult, Tbl)))))
				fetchBonusGamePassOwnershipForPromotion(WithoutFeaturedPromotionResult)
				Signal2_7(Result.notificationFreeTrialTopBarChip == true)
				
				if FFlagEnableExperienceShopGlobalIconModule then
					local Metadata = Result.metadata
					Signal2_4(Metadata)
					Signal2_5((if Metadata == nil then nil else Metadata.inExperienceGlobalIconEnabled) == "true")
					Signal2_6(Metadata ~= nil and Metadata.newOffers == true)
				end
				if FFlagHideOfferNotificationsWhenShopEmpty then
					InExperienceOffersModule.getOffersStore(false).setShopHasItems(HasOfferEligibleCategoryModule(Result.categories))
				end
				FailedItems = Result.failedItems or {}
				Signal2_2(false)
				Flag4 = false
				Flag5 = Count1 == Count
				Inverted = not Flag5
				local Flag2 = nil
				
				if FFlagLuaAppEnableGamePassFreeTrialsModule and not FFlagShopUseMockGamePassTrialAvailabilitiesModule then
					local GamePassTrialAvailabilities = Result.gamePassTrialAvailabilities
					
					if GamePassTrialAvailabilities == nil or Flag1 or Flag then
						Flag2 = false
					else
						Signal2_9(GamePassTrialAvailabilities)
						Flag1 = true
						
						if FFlagEnableGamePassTrialUnifiedLoggingModule then
							Signal2_13("settled")
						end
						Flag2 = true
					end
				else
					Flag2 = false
				end
				if not Flag2 then
					Callback()
				end
				if not FFlagEnableOffersPrefetch then
					InExperienceOffersModule.getOffersStore(false).fetchOffers(list)
				end
				local WithoutFeaturedPromotionResult1 = WithoutFeaturedPromotionResult
				streamProductInfoIntoSections(WithoutFeaturedPromotionResult1, buildProductInfoRequestsForHydration(WithoutFeaturedPromotionResult1, FailedItems), FailedItems, nil)
			end):catch(function(Err)
				-- upvalues: Signal2_3 (upval), Signal2 (upval), Signal2_1 (upval), FailedItems (upval), Signal2_2 (upval), Flag4 (upval)
				Signal2_3(Err)
				Signal2({})
				Signal2_1({})
				FailedItems = {}
				Signal2_2(false)
				Flag4 = false
			end)
			
			return
		end
	end
	
	local function fetchAllShopData()
		-- upvalues: Inverted (ref), FFlagEnablePartialDisplayInExperienceShopModule (upval), runPartialDisplayShopFetch (copy), FetchShopWidgetsOnlyModule (upval), MockFetchAllShopDataModule (upval), runShopFetch (copy), FetchAllShopDataModule (upval)
		if Inverted then return end
		if if typeof(FFlagEnablePartialDisplayInExperienceShopModule) == "function" then FFlagEnablePartialDisplayInExperienceShopModule() else FFlagEnablePartialDisplayInExperienceShopModule then
			runPartialDisplayShopFetch(FetchShopWidgetsOnlyModule, MockFetchAllShopDataModule.fetchShopWidgetsOnly, "fetchAllShopData")
			
			return
		else
			runShopFetch(FetchAllShopDataModule, MockFetchAllShopDataModule.fetchAllShopData, "fetchAllShopData")
		end
	end
	
	local function prefetchWidgetsOnly()
		-- upvalues: Inverted (ref), runShopFetch (copy), FetchShopWidgetsOnlyModule (upval), MockFetchAllShopDataModule (upval)
		if not Inverted then
			runShopFetch(FetchShopWidgetsOnlyModule, MockFetchAllShopDataModule.fetchShopWidgetsOnly, "prefetchWidgetsOnly")
			
			return
		end
	end
	
	local function refreshShopItemInfo()
		-- upvalues: Flag5 (ref), Flag6 (ref), Flag7 (ref), InExperienceShop (upval), WithoutFeaturedPromotionResult (ref), Signal1 (copy), FFlagEnableInExperienceShop (upval), FailedItems (ref), FFlagEnablePartialDisplayInExperienceShopModule (upval), streamProductInfoIntoSections (copy), FFlagShopUseMockDataModule (upval), FFlagShopUseMockMultiGetProductInfoModule (upval), MockMultiGetProductInfoModule (upval), MultiGetProductInfoModule (upval), Count1 (ref), PromoteBonusRobuxPackageToTopPicksModule (upval), Tbl (copy), Signal2_1 (copy), sortRobuxPackagesInSections (copy), fetchBonusGamePassOwnershipForPromotion (copy)
		if not Flag5 or Flag6 or Flag7 then return end
		local RefreshShopItemsModule = require(InExperienceShop.Api.refreshShopItems)
		local HydrateRobuxBonusItemsModule = require(InExperienceShop.Api.hydrateRobuxBonusItems)
		local WithoutFeaturedPromotionResult1 = if #WithoutFeaturedPromotionResult > 0 then WithoutFeaturedPromotionResult else Signal1(false)
		local RequestsFromSections = RefreshShopItemsModule.buildRequestsFromSections(WithoutFeaturedPromotionResult1)
		
		if FFlagEnableInExperienceShop then
			HydrateRobuxBonusItemsModule.appendBonusItemRequests(RequestsFromSections, WithoutFeaturedPromotionResult1)
		end
		local FailedItems1 = FailedItems
		RefreshShopItemsModule.appendFailedItemRequests(RequestsFromSections, FailedItems1)
		
		if #RequestsFromSections == 0 then return end
		Flag6 = true
		
		if if typeof(FFlagEnablePartialDisplayInExperienceShopModule) == "function" then FFlagEnablePartialDisplayInExperienceShopModule() else FFlagEnablePartialDisplayInExperienceShopModule then
			streamProductInfoIntoSections(WithoutFeaturedPromotionResult1, RequestsFromSections, FailedItems1, function()
				-- upvalues: Flag6 (upval)
				Flag6 = false
			end)
			
			return
		else
			local MultiGetProductInfoResult = if FFlagShopUseMockDataModule and FFlagShopUseMockMultiGetProductInfoModule then MockMultiGetProductInfoModule.multiGetProductInfo(RequestsFromSections, 0) else MultiGetProductInfoModule(RequestsFromSections)
			local Count = Count1
			MultiGetProductInfoResult:andThen(function(Result)
				-- upvalues: Count (copy), Count1 (upval), Flag6 (upval), RefreshShopItemsModule (copy), WithoutFeaturedPromotionResult1 (copy), FFlagEnableInExperienceShop (upval), HydrateRobuxBonusItemsModule (copy), FailedItems1 (copy), FailedItems (upval), WithoutFeaturedPromotionResult (upval), PromoteBonusRobuxPackageToTopPicksModule (upval), Tbl (upval), Signal2_1 (upval), sortRobuxPackagesInSections (upval), fetchBonusGamePassOwnershipForPromotion (upval)
				if Count == Count1 then
					local MergeProductInfoIntoSectionsResult = RefreshShopItemsModule.mergeProductInfoIntoSections(WithoutFeaturedPromotionResult1, Result)
					local InsertRecoveredItemsIntoSectionsResult, InsertRecoveredItemsIntoSectionsResult2 = RefreshShopItemsModule.insertRecoveredItemsIntoSections(if FFlagEnableInExperienceShop then HydrateRobuxBonusItemsModule.mergeBonusItemDetailsIntoSections(MergeProductInfoIntoSectionsResult, Result) else MergeProductInfoIntoSectionsResult, Result, FailedItems1)
					FailedItems = InsertRecoveredItemsIntoSectionsResult2
					WithoutFeaturedPromotionResult = PromoteBonusRobuxPackageToTopPicksModule.withoutFeaturedPromotion(InsertRecoveredItemsIntoSectionsResult)
					Signal2_1((sortRobuxPackagesInSections((PromoteBonusRobuxPackageToTopPicksModule.promoteBonusRobuxPackageToTopPicks(WithoutFeaturedPromotionResult, Tbl)))))
					fetchBonusGamePassOwnershipForPromotion(WithoutFeaturedPromotionResult)
					Flag6 = false
					
					return
				else
					Flag6 = false
				end
			end):catch(function(Err)
				-- upvalues: Flag6 (upval)
				warn("[Shop] refreshShopItemInfo failed", (tostring(Err)))
				Flag6 = false
			end)
		end
	end
	
	local function onShopOpened()
		-- upvalues: FFlagOfferNineDotActivityIndicator (upval), FFlagOfferNotifyOnGlobalIcon (upval), InExperienceOffersModule (upval), FFlagEnableShopExposureLoggingModule (upval), Parent (upval), FStringExperienceShopLayer1Module (upval), FStringExperienceShopLayer2Module (upval), FFlagEnableShopFlagLinkedExposureLoggingModule (upval), FStringExperienceShopFlagLinkedLayerModule (upval), FFlagLuaAppEnableGamePassFreeTrialsModule (upval), Flag1 (ref), Flag5 (ref), Flag (ref), Callback (ref), Flag2 (ref), Inverted (ref), runShopFetch (copy), FetchAllShopDataModule (upval), MockFetchAllShopDataModule (upval), FFlagEnablePartialDisplayInExperienceShopModule (upval), runPartialDisplayShopFetch (copy), FetchShopWidgetsOnlyModule (upval), refreshShopItemInfo (copy)
		if FFlagOfferNineDotActivityIndicator or FFlagOfferNotifyOnGlobalIcon then
			InExperienceOffersModule.getOffersStore(false).markInExperienceShopOpened()
		end
		if FFlagEnableShopExposureLoggingModule then
			local IXPServiceWrapper = require(Parent.IxpServiceWrapper).IXPServiceWrapper
			
			for _, value in {
				FStringExperienceShopLayer1Module,
				FStringExperienceShopLayer2Module
			} do
				if value ~= "" then
					IXPServiceWrapper:LogUserLayerExposure(value)
				end
			end
		end
		if FFlagEnableShopFlagLinkedExposureLoggingModule and FStringExperienceShopFlagLinkedLayerModule ~= "" then
			require(Parent.IxpServiceWrapper).IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FStringExperienceShopFlagLinkedLayerModule)
		end
		if FFlagLuaAppEnableGamePassFreeTrialsModule and not Flag1 then
			if Flag5 and not Flag then
				Callback()
			else
				Flag2 = true
			end
		end
		if Inverted then
			runShopFetch(FetchAllShopDataModule, MockFetchAllShopDataModule.fetchAllShopData, "fetchAllShopData")
		elseif not Inverted then
			if if typeof(FFlagEnablePartialDisplayInExperienceShopModule) == "function" then FFlagEnablePartialDisplayInExperienceShopModule() else FFlagEnablePartialDisplayInExperienceShopModule then
				runPartialDisplayShopFetch(FetchShopWidgetsOnlyModule, MockFetchAllShopDataModule.fetchShopWidgetsOnly, "fetchAllShopData")
			else
				runShopFetch(FetchAllShopDataModule, MockFetchAllShopDataModule.fetchAllShopData, "fetchAllShopData")
			end
		end
		refreshShopItemInfo()
	end
	
	local function refreshRobuxWidgetsAfterPurchase()
		-- upvalues: FFlagRefetchRobuxWidgetAfterPurchaseModule (upval), PromiseModule (upval), Flag5 (ref), Inverted (ref), Flag3 (ref), ShopDebugLoggerModule (upval), FFlagShopUseMockDataModule (upval), MockFetchAllShopDataModule (upval), FetchRobuxWidgetsAfterPurchaseModule (upval), MergeRobuxShopDataModule (upval), Signal (copy), WithoutFeaturedPromotionResult (ref), Signal2 (copy), PromoteBonusRobuxPackageToTopPicksModule (upval), Tbl (copy), Signal2_1 (copy), sortRobuxPackagesInSections (copy), fetchBonusGamePassOwnershipForPromotion (copy)
		if not FFlagRefetchRobuxWidgetAfterPurchaseModule then
			return PromiseModule.resolve()
		elseif not Flag5 and not Inverted then
			return PromiseModule.resolve()
		elseif Flag3 then
			return PromiseModule.resolve()
		else
			Flag3 = true
			ShopDebugLoggerModule.log("refreshRobuxWidgetsAfterPurchase: start")
			
			return (if FFlagShopUseMockDataModule then MockFetchAllShopDataModule.fetchRobuxWidgetsAfterPurchase(0) else FetchRobuxWidgetsAfterPurchaseModule.fetchRobuxWidgetsAfterPurchase()):andThen(function(Result)
				-- upvalues: ShopDebugLoggerModule (upval), MergeRobuxShopDataModule (upval), Signal (upval), WithoutFeaturedPromotionResult (upval), Signal2 (upval), PromoteBonusRobuxPackageToTopPicksModule (upval), Tbl (upval), Signal2_1 (upval), sortRobuxPackagesInSections (upval), fetchBonusGamePassOwnershipForPromotion (upval)
				if type(Result) == "table" and (type(Result.categories) == "table" and type(Result.sections) == "table") then
					local MergeRobuxShopDataModuleResult, MergeRobuxShopDataModuleResult2 = MergeRobuxShopDataModule(Signal(false), WithoutFeaturedPromotionResult, Result)
					Signal2(MergeRobuxShopDataModuleResult)
					WithoutFeaturedPromotionResult = PromoteBonusRobuxPackageToTopPicksModule.withoutFeaturedPromotion(MergeRobuxShopDataModuleResult2)
					Signal2_1((sortRobuxPackagesInSections((PromoteBonusRobuxPackageToTopPicksModule.promoteBonusRobuxPackageToTopPicks(WithoutFeaturedPromotionResult, Tbl)))))
					fetchBonusGamePassOwnershipForPromotion(WithoutFeaturedPromotionResult)
					
					return
				else
					ShopDebugLoggerModule.log("refreshRobuxWidgetsAfterPurchase: skip, invalid payload")
				end
			end):catch(function(Err)
				-- upvalues: ShopDebugLoggerModule (upval)
				ShopDebugLoggerModule.logLazy(function(): string
					-- upvalues: Err (copy)
					return "refreshRobuxWidgetsAfterPurchase: failed err=" .. tostring(Err)
				end)
			end):finally(function()
				-- upvalues: Flag3 (upval)
				Flag3 = false
			end)
		end
	end
	
	local _ = function()
		-- upvalues: Count (ref), Flag5 (ref), Inverted (ref)
		Count += 1
		
		if Flag5 then
			Flag5 = false
			Inverted = true
		end
	end
	
	local function pollOwnershipUntilTrue(Callback, Number, p4, ScaledPOLLBACKOFFMULTIPLIER)
		-- upvalues: PromiseModule (upval), pollOwnershipUntilTrue (copy), ConstantsModule (upval)
		return Callback(Number):andThen(function(Result)
			-- upvalues: p4 (copy), PromiseModule (upval), ScaledPOLLBACKOFFMULTIPLIER (copy), pollOwnershipUntilTrue (upval), Callback (copy), Number (copy), ConstantsModule (upval)
			return if Result then true else p4 > 1 and PromiseModule.delay(ScaledPOLLBACKOFFMULTIPLIER):andThen(function()
				-- upvalues: pollOwnershipUntilTrue (upval), Callback (upval), Number (upval), p4 (upval), ScaledPOLLBACKOFFMULTIPLIER (upval), ConstantsModule (upval)
				return pollOwnershipUntilTrue(Callback, Number, p4 - 1, ScaledPOLLBACKOFFMULTIPLIER * ConstantsModule.POLL_BACKOFF_MULTIPLIER)
			end)
		end):catch(function(Err)
			-- upvalues: p4 (copy), Number (copy), PromiseModule (upval), ScaledPOLLBACKOFFMULTIPLIER (copy), pollOwnershipUntilTrue (upval), Callback (copy), ConstantsModule (upval)
			if p4 <= 1 then
				warn("[Shop] pollOwnershipUntilTrue exhausted with engine error", Number, (tostring(Err)))
				
				return nil
			else
				return PromiseModule.delay(ScaledPOLLBACKOFFMULTIPLIER):andThen(function()
					-- upvalues: pollOwnershipUntilTrue (upval), Callback (upval), Number (upval), p4 (upval), ScaledPOLLBACKOFFMULTIPLIER (upval), ConstantsModule (upval)
					return pollOwnershipUntilTrue(Callback, Number, p4 - 1, ScaledPOLLBACKOFFMULTIPLIER * ConstantsModule.POLL_BACKOFF_MULTIPLIER)
				end)
			end
		end)
	end
	
	local function pollGamePassOwnershipAfterPurchase(Key, FIntShopOwnershipFetchMaxAttemptsModule, FetchOwnedGamePass, Enabled, Callback1)
		-- upvalues: t1 (copy), ShopDebugLoggerModule (upval), pollOwnershipUntilTrue (copy), ConstantsModule (upval), writeOwnership (copy), FFlagRefetchTrialsAfterGamePassPurchaseModule (upval), Signal2_9 (copy), reconcileTrials (copy), Signal10 (copy), Flag1 (ref), Callback (ref), FFlagRefetchShopWidgetsAfterPassPurchaseModule (upval), Count (ref), Flag5 (ref), Inverted (ref), Players (upval), MarketplaceService (upval), PromiseModule (upval)
		if t1[Key] then
			ShopDebugLoggerModule.logLazy(function(): string
				-- upvalues: Key (copy)
				return "pollGamePassOwnership: already in flight itemId=" .. Key
			end)
			
			return
		end
		local Number: number? = tonumber(Key)
		
		if Number == nil then
			ShopDebugLoggerModule.logLazy(function(): string
				-- upvalues: Key (copy)
				return "pollGamePassOwnership: skip invalid itemId=" .. Key
			end)
			
			return
		else
			t1[Key] = true
			ShopDebugLoggerModule.logLazy(function(): string
				-- upvalues: Key (copy), FIntShopOwnershipFetchMaxAttemptsModule (copy), Enabled (copy)
				return "pollGamePassOwnership: start itemId=" .. Key .. " maxAttempts=" .. tostring(FIntShopOwnershipFetchMaxAttemptsModule) .. " signalOnSuccess=" .. tostring(Enabled == true)
			end)
			PromiseModule.delay(ConstantsModule.POLL_INITIAL_DELAY_SECONDS):andThen(function()
				-- upvalues: pollOwnershipUntilTrue (upval), FetchOwnedGamePass (copy), Number (copy), FIntShopOwnershipFetchMaxAttemptsModule (copy), ConstantsModule (upval), ShopDebugLoggerModule (upval), Key (copy), writeOwnership (upval), FFlagRefetchTrialsAfterGamePassPurchaseModule (upval), Signal2_9 (upval), reconcileTrials (upval), Signal10 (upval), Flag1 (upval), Callback (upval), FFlagRefetchShopWidgetsAfterPassPurchaseModule (upval), Count (upval), Flag5 (upval), Inverted (upval), Callback1 (copy), Enabled (copy), Players (upval), MarketplaceService (upval), t1 (upval)
				pollOwnershipUntilTrue(FetchOwnedGamePass, Number, FIntShopOwnershipFetchMaxAttemptsModule, ConstantsModule.POLL_INITIAL_DELAY_SECONDS):andThen(function(Enabled1)
					-- upvalues: ShopDebugLoggerModule (upval), Key (upval), writeOwnership (upval), FFlagRefetchTrialsAfterGamePassPurchaseModule (upval), Signal2_9 (upval), reconcileTrials (upval), Signal10 (upval), Flag1 (upval), Callback (upval), FFlagRefetchShopWidgetsAfterPassPurchaseModule (upval), Count (upval), Flag5 (upval), Inverted (upval), Callback1 (upval), Enabled (upval), Players (upval), MarketplaceService (upval), Number (upval)
					ShopDebugLoggerModule.logLazy(function(): string
						-- upvalues: Key (upval), Enabled1 (copy)
						return "pollGamePassOwnership: result itemId=" .. Key .. " owned=" .. tostring(Enabled1)
					end)
					
					if Enabled1 ~= true then return end
					writeOwnership(Key, Enabled1)
					
					if FFlagRefetchTrialsAfterGamePassPurchaseModule then
						Signal2_9((reconcileTrials(Signal10(false))))
						Flag1 = false
						Callback()
					end
					if FFlagRefetchShopWidgetsAfterPassPurchaseModule then
						Count += 1
						
						if Flag5 then
							Flag5 = false
							Inverted = true
						end
					end
					if Callback1 ~= nil then
						Callback1(Key)
					end
					if Enabled then
						local LocalPlayer = Players.LocalPlayer
						
						if LocalPlayer ~= nil then
							ShopDebugLoggerModule.logLazy(function(): string
								-- upvalues: Key (upval)
								return "pollGamePassOwnership: SignalPromptGamePassPurchaseFinished itemId=" .. Key
							end)
							MarketplaceService:SignalPromptGamePassPurchaseFinished(LocalPlayer, Number, true)
						end
					end
				end):finally(function()
					-- upvalues: t1 (upval), Key (upval)
					t1[Key] = nil
				end)
			end)
		end
	end
	
	MarketplaceService.PromptGamePassPurchaseFinished:Connect(function(Player, GamePassId, WasPurchased)
		-- upvalues: Players (upval), FFlagEnableFreeTrialTopBarChipModule (upval), Signal2_18 (copy), pollGamePassOwnershipAfterPurchase (copy), FIntShopOwnershipFetchMaxAttemptsModule (upval), fetchOwnedGamePass (copy)
		if not WasPurchased then return end
		local LocalPlayer = Players.LocalPlayer
		
		if LocalPlayer ~= nil and Player.UserId == LocalPlayer.UserId then
			pollGamePassOwnershipAfterPurchase(tostring(GamePassId), FIntShopOwnershipFetchMaxAttemptsModule, fetchOwnedGamePass, nil, if FFlagEnableFreeTrialTopBarChipModule then function(GamePassId)
				-- upvalues: Signal2_18 (upval)
				Signal2_18({ gamePassId = GamePassId })
			end else nil)
			
			return
		end
	end)
	
	if FFlagEnableInExperienceShop then
		local function pollBonusOwnershipAfterNativeRobuxPurchase(p4, p5, Player)
			-- upvalues: Players (upval), ShopDebugLoggerModule (upval), v1 (ref), v2 (ref), v3 (ref), FFlagRefetchRobuxWidgetAfterPurchaseModule (upval), FFlagShopRobuxPurchaseCompletionModalModule (upval), Signal2_12 (copy), FFlagShopUseMockUserOwnsGamePassModule (upval), MockUserOwnsGamePassModule (upval), UserOwnsGamePassHttpModule (upval), pollGamePassOwnershipAfterPurchase (copy), FIntShopOwnershipFetchMaxAttemptsModule (upval), FFlagSkipPaymentSessionForPlainRobuxModule (upval), refreshRobuxWidgetsAfterPurchase (copy)
			if Player ~= nil then
				local LocalPlayer = Players.LocalPlayer
				
				if LocalPlayer == nil or Player.UserId ~= LocalPlayer.UserId then
					ShopDebugLoggerModule.log("NativePurchaseFinished: ignored, not local player")
					
					return
				end
			end
			local Key = v1
			local v4 = v2
			local v5 = v3
			
			if v4 == nil or not FFlagRefetchRobuxWidgetAfterPurchaseModule and Key == nil and (not FFlagShopRobuxPurchaseCompletionModalModule or v5 == nil) then
				ShopDebugLoggerModule.log("NativePurchaseFinished: skip, no pending shop Robux purchase")
				
				return
			end
			if tostring(p5) ~= v4 then
				ShopDebugLoggerModule.logLazy(function(): string
					-- upvalues: p5 (copy), v4 (copy)
					return "NativePurchaseFinished: skip, sku mismatch productId=" .. tostring(p5) .. " pendingStoreSku=" .. v4
				end)
				
				return
			end
			v1 = nil
			v2 = nil
			v3 = nil
			
			if not p4 then
				ShopDebugLoggerModule.logLazy(function(): string
					-- upvalues: Key (copy)
					return "NativePurchaseFinished: skip, not purchased bonusGamePassId=" .. tostring(Key)
				end)
				
				return
			end
			if FFlagShopRobuxPurchaseCompletionModalModule and v5 ~= nil then
				Signal2_12(v5)
			end
			if Key ~= nil then
				ShopDebugLoggerModule.logLazy(function(): string
					-- upvalues: Key (copy)
					return "NativePurchaseFinished: polling bonusGamePassId=" .. Key
				end)
				pollGamePassOwnershipAfterPurchase(Key, FIntShopOwnershipFetchMaxAttemptsModule, if FFlagShopUseMockUserOwnsGamePassModule then MockUserOwnsGamePassModule else UserOwnsGamePassHttpModule, true)
			end
			if FFlagRefetchRobuxWidgetAfterPurchaseModule and (Key ~= nil or not FFlagSkipPaymentSessionForPlainRobuxModule) then
				refreshRobuxWidgetsAfterPurchase()
			end
		end
		
		local function onNativePurchaseFinished(Player, p4, p5, p6)
			-- upvalues: ShopDebugLoggerModule (upval), pollBonusOwnershipAfterNativeRobuxPurchase (copy)
			ShopDebugLoggerModule.logLazy(function(): string
				-- upvalues: p4 (copy), p5 (copy), p6 (copy)
				return "NativePurchaseFinished: productId=" .. tostring(p4) .. " wasPurchased=" .. tostring(p5) .. " checkoutSessionId=" .. tostring(p6)
			end)
			pollBonusOwnershipAfterNativeRobuxPurchase(p5, p4, Player)
		end
		
		local function onNativePurchaseFinishedWithLocalPlayer(p4, p5, p6)
			-- upvalues: ShopDebugLoggerModule (upval), pollBonusOwnershipAfterNativeRobuxPurchase (copy)
			ShopDebugLoggerModule.logLazy(function(): string
				-- upvalues: p4 (copy), p5 (copy), p6 (copy)
				return "NativePurchaseFinishedWithLocalPlayer: productId=" .. tostring(p4) .. " wasPurchased=" .. tostring(p5) .. " checkoutSessionId=" .. tostring(p6)
			end)
			pollBonusOwnershipAfterNativeRobuxPurchase(p5, p4, nil)
		end
		
		local _ = function(Signal, Callback)
			if typeof(Signal) == "RBXScriptSignal" or type(Signal) == "table" and Signal.Connect ~= nil then
				Signal:Connect(Callback)
			end
		end
		
		local NativePurchaseWithLocalPlayerEngineFeature = game:GetEngineFeature("NativePurchaseWithLocalPlayer")
		ShopDebugLoggerModule.logLazy(function(): string
			-- upvalues: FFlagLuaAppEnableNativePurchaseFinishedV2Signals (upval), NativePurchaseWithLocalPlayerEngineFeature (copy)
			return "NativePurchaseFinished: connecting v2=" .. tostring(FFlagLuaAppEnableNativePurchaseFinishedV2Signals) .. " localPlayerFeature=" .. tostring(NativePurchaseWithLocalPlayerEngineFeature)
		end)
		local NativePurchaseFinished = MarketplaceService.NativePurchaseFinished
		
		if typeof(NativePurchaseFinished) == "RBXScriptSignal" or type(NativePurchaseFinished) == "table" and NativePurchaseFinished.Connect ~= nil then
			NativePurchaseFinished:Connect(onNativePurchaseFinished)
		end
		if FFlagLuaAppEnableNativePurchaseFinishedV2Signals then
			local NativePurchaseFinishedV2 = MarketplaceService.NativePurchaseFinishedV2
			
			if typeof(NativePurchaseFinishedV2) == "RBXScriptSignal" or type(NativePurchaseFinishedV2) == "table" and NativePurchaseFinishedV2.Connect ~= nil then
				NativePurchaseFinishedV2:Connect(onNativePurchaseFinished)
			end
		end
		if NativePurchaseWithLocalPlayerEngineFeature then
			local NativePurchaseFinishedWithLocalPlayer = MarketplaceService.NativePurchaseFinishedWithLocalPlayer
			
			if typeof(NativePurchaseFinishedWithLocalPlayer) == "RBXScriptSignal" or type(NativePurchaseFinishedWithLocalPlayer) == "table" and NativePurchaseFinishedWithLocalPlayer.Connect ~= nil then
				NativePurchaseFinishedWithLocalPlayer:Connect(onNativePurchaseFinishedWithLocalPlayer)
			end
			if FFlagLuaAppEnableNativePurchaseFinishedV2Signals then
				local NativePurchaseFinishedWithLocalPlayerV2 = MarketplaceService.NativePurchaseFinishedWithLocalPlayerV2
				
				if typeof(NativePurchaseFinishedWithLocalPlayerV2) == "RBXScriptSignal" or type(NativePurchaseFinishedWithLocalPlayerV2) == "table" and NativePurchaseFinishedWithLocalPlayerV2.Connect ~= nil then
					NativePurchaseFinishedWithLocalPlayerV2:Connect(onNativePurchaseFinishedWithLocalPlayer)
				end
			end
		end
	end
	return {
		getCategories = Signal,
		getSections = Signal1,
		getLoading = Signal3,
		getError = Signal4,
		getOwnership = Signal9,
		getTrialAvailabilities = Signal10,
		getTrialAvailabilityPhase = Signal14,
		getTrialRedemptionInFlight = Signal17,
		getTrialRedeemSuccessCount = Signal20,
		getTrialRedemptionError = Signal21,
		getTrialRedeemThumbnail = Signal18,
		dismissTrialRedemptionError = function()
			-- upvalues: Signal2_20 (copy)
			Signal2_20(nil)
		end,
		getBonusPromotionEligibility = Signal11,
		getItemsPerRow = Signal12,
		getMetadata = Signal5,
		getGlobalIconBackendEnabled = Signal6,
		getGlobalIconHasNewOffers = Signal7,
		getNotificationFreeTrialTopBarChip = Signal8,
		getPurchasedOwnedGamePass = Signal19,
		getShouldOpenToRobuxTab = Signal15,
		getOpenedFromBuyRobux = Signal16,
		getPurchasedRobuxAmount = Signal13,
		dismissRobuxPurchaseSuccess = function()
			-- upvalues: Signal2_12 (copy)
			Signal2_12(nil)
		end,
		onShopOpened = onShopOpened,
		fetchAllShopData = fetchAllShopData,
		prefetchWidgetsOnly = prefetchWidgetsOnly,
		refreshShopItemInfo = refreshShopItemInfo,
		refreshRobuxWidgetsAfterPurchase = refreshRobuxWidgetsAfterPurchase,
		fetchGamePassOwnership = fetchGamePassOwnership,
		currentlyOwnsGamePass = currentlyOwnsGamePass,
		redeemGamePassTrial = redeemGamePassTrial,
		pollGamePassOwnership = pollGamePassOwnershipAfterPurchase,
		bonusGamePassIdForNativePurchase = bonusGamePassIdForNativePurchase,
		setItemsPerRow = function(p4)
			-- upvalues: Signal2_11 (copy)
			Signal2_11(p4)
		end,
		setShouldOpenToRobuxTab = Signal2_14,
		setOpenedFromBuyRobux = Signal2_15
	}
end