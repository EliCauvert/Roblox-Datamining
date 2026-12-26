-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 9.4ms ]]

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local RobloxSubscriptionStoreModule = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)
local _ = require(RobloxSubscriptionPurchaseApp.Models.GetRobloxSubscriptionProductsModel)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local GetPeriodTypeDisplayLabelModule = require(RobloxSubscriptionPurchaseApp.Utils.getPeriodTypeDisplayLabel)
local GetFreeTrialOfferModule = require(RobloxSubscriptionPurchaseApp.Utils.getFreeTrialOffer)
local GetTrialUnlockDaysModule = require(RobloxSubscriptionPurchaseApp.Utils.getTrialUnlockDays)
local IsSupportedTrialPeriodTypeModule = require(RobloxSubscriptionPurchaseApp.Utils.isSupportedTrialPeriodType)
local SignalsReactModule = require(Parent.SignalsReact)
local RobloxPlusUpdateDiscountIcons = game:DefineFastFlag("RobloxPlusUpdateDiscountIcons", false)
local FFlagRobloxPlusEnableNewFeatureListModule = require(RobloxSubscriptionPurchaseApp.Flags.FFlagRobloxPlusEnableNewFeatureList)
local FFlagRobloxPlusTrialDiscountTimingModule = require(RobloxSubscriptionPurchaseApp.Flags.FFlagRobloxPlusTrialDiscountTiming)
local FFlagEnablePlusReferralLandingSheet = require(Parent.SharedFlags).FFlagEnablePlusReferralLandingSheet
local FFlagRobloxPlusAppIconBenefitModule = require(RobloxSubscriptionPurchaseApp.Flags.FFlagRobloxPlusAppIconBenefit)
local FFlagRobloxPlusSheetLayoutOptionsModule = require(RobloxSubscriptionPurchaseApp.Flags.FFlagRobloxPlusSheetLayoutOptions)
local FFlagAppIconSelectionPage = require(Parent.SharedFlags).FFlagAppIconSelectionPage
local UniversalAppPolicyModule = if FFlagRobloxPlusAppIconBenefitModule then require(Parent.UniversalAppPolicy) else nil
local Array = LuauPolyfillModule.Array
local FeatureRowModule = require(script.Parent.FeatureRow)
local _ = require(RobloxSubscriptionPurchaseApp.types)
local View = FoundationModule.View
local IconName = FoundationModule.Enums.IconName

local function getVirtualTransactionDiscounts(FeatureConfig)
	if not FeatureConfig or not FeatureConfig.VirtualTransactionDiscounts then
		return nil, nil
	end
	local v1 = nil
	local v2 = nil
	
	for _, VirtualTransactionDiscount in ipairs(FeatureConfig.VirtualTransactionDiscounts) do
		if typeof(VirtualTransactionDiscount) == "table" and typeof(VirtualTransactionDiscount.PeriodIndex) == "number" then
			if VirtualTransactionDiscount.PeriodIndex == 0 then
				v1 = v1 or VirtualTransactionDiscount
			elseif VirtualTransactionDiscount.PeriodIndex > 0 and (v2 == nil or VirtualTransactionDiscount.PeriodIndex < v2.PeriodIndex) then
				v2 = VirtualTransactionDiscount
			end
		end
	end
	return v1, v2
end

local function getPrivateServerDiscount(p1)
	-- upvalues: Array (copy)
	if p1 and p1.PrivateServerDiscounts then
		return Array.find(p1.PrivateServerDiscounts, function(p2): boolean
			return typeof(p2) == "table" and typeof(p2.PeriodIndex) == "number" and p2.PeriodIndex == 0
		end)
	else
		return nil
	end
end

return function(p1)
	-- upvalues: RobloxSubscriptionStoreModule (copy), SignalsReactModule (copy), GetPeriodTypeDisplayLabelModule (copy), FFlagRobloxPlusTrialDiscountTimingModule (copy), GetFreeTrialOfferModule (copy), IsSupportedTrialPeriodTypeModule (copy), UseLocalizationFunction (copy), getVirtualTransactionDiscounts (copy), Array (copy), GetTrialUnlockDaysModule (copy), FFlagRobloxPlusAppIconBenefitModule (copy), FFlagAppIconSelectionPage (copy), UniversalAppPolicyModule (copy), FeatureRowModule (copy), FFlagRobloxPlusSheetLayoutOptionsModule (copy), FFlagRobloxPlusEnableNewFeatureListModule (copy), IconName (copy), RobloxPlusUpdateDiscountIcons (copy), ReactModule (copy), View (copy), FFlagEnablePlusReferralLandingSheet (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(RobloxSubscriptionStoreModule.get().getRobloxSubscriptionProduct)
	local Text: string = UseSignalStateResult and UseSignalStateResult.PeriodType and tostring(UseSignalStateResult.PeriodType) or ""
	local PeriodTypeDisplayLabelModule = GetPeriodTypeDisplayLabelModule(Text, true)
	local FreeTrialOfferModule = if FFlagRobloxPlusTrialDiscountTimingModule then GetFreeTrialOfferModule(UseSignalStateResult) else nil
	local IsSupportedTrialPeriodTypeModule1 = FFlagRobloxPlusTrialDiscountTimingModule and (FreeTrialOfferModule ~= nil and IsSupportedTrialPeriodTypeModule(FreeTrialOfferModule.PeriodType))
	local UseLocalizationResult = UseLocalizationFunction({ periodType = PeriodTypeDisplayLabelModule })
	local FeatureConfig = UseSignalStateResult and (UseSignalStateResult.ProductTypeDetails and (UseSignalStateResult.ProductTypeDetails.RobloxSubscriptionProductDetails and UseSignalStateResult.ProductTypeDetails.RobloxSubscriptionProductDetails.FeatureConfig))
	local VirtualTransactionDiscounts, VirtualTransactionDiscounts2 = getVirtualTransactionDiscounts(FeatureConfig)
	local FindResult = if FeatureConfig and FeatureConfig.PrivateServerDiscounts then Array.find(FeatureConfig.PrivateServerDiscounts, function(p2): boolean
		return typeof(p2) == "table" and typeof(p2.PeriodIndex) == "number" and p2.PeriodIndex == 0
	end) else nil
	local TrialUnlockDaysModule = if IsSupportedTrialPeriodTypeModule1 then GetTrialUnlockDaysModule(FreeTrialOfferModule, VirtualTransactionDiscounts2 and VirtualTransactionDiscounts2.PeriodIndex, Text) else nil
	local ShowAppIconSetting = FFlagRobloxPlusAppIconBenefitModule and (FFlagAppIconSelectionPage and UniversalAppPolicyModule.getAppFeaturePolicies().getShowAppIconSetting())
	local UseLocalizationResult1 = UseLocalizationFunction({
		robuxTransfersText = "Feature.RobloxSubscription.Label.BlackbirdTr",
		privateServerDiscountText = "Feature.RobloxSubscription.Label.BlackbirdPSDiscount",
		discountFeatureText = "Feature.RobloxSubscription.Description.Benefit.DiscountV2",
		baseVirtualTransactionDiscountText = {
			"Feature.RobloxSubscription.Label.BlackbirdVTDiscountFirst",
			discountPercent = VirtualTransactionDiscounts and VirtualTransactionDiscounts.DiscountPercent or 0
		},
		nextVirtualTransactionDiscountText = {
			"Feature.RobloxSubscription.Label.BlackbirdVTDiscountSecond",
			discountPercent = VirtualTransactionDiscounts2 and VirtualTransactionDiscounts2.DiscountPercent or 0,
			periodIndex = VirtualTransactionDiscounts2 and VirtualTransactionDiscounts2.PeriodIndex or 0,
			periodType = UseLocalizationResult.periodType
		},
		discountFeatureTextV3 = if IsSupportedTrialPeriodTypeModule1 then {
			"Feature.RobloxSubscription.Description.Benefit.DiscountV3",
			trialUnlockDays = TrialUnlockDaysModule
		} else nil,
		customizeFeatureText = if ShowAppIconSetting then "Feature.RobloxSubscription.Description.Benefit.CustomizeWithAppIcon" else "Feature.RobloxSubscription.Description.Benefit.Customize"
	})
	local List = {}
	
	local function addRow(Tag, BaseVirtualTransactionDiscountText) --[[ Line: 154 | Recovered 9 calls inlined by the compiler ]]
		-- upvalues: List (copy), FeatureRowModule (upval), FFlagRobloxPlusSheetLayoutOptionsModule (upval), p1 (copy)
		table.insert(List, FeatureRowModule({
			layoutOrder = #List + 1,
			iconName = Tag,
			text = BaseVirtualTransactionDiscountText,
			compact = if FFlagRobloxPlusSheetLayoutOptionsModule then p1.dense else nil
		}))
	end
	
	if FFlagRobloxPlusSheetLayoutOptionsModule then
		for _, Value in p1.leadingBenefits or {} do
			addRow(Value.iconName, Value.text)
		end
	end
	if FFlagRobloxPlusEnableNewFeatureListModule then
		if p1.noPurchaseMethodRequired then
			if VirtualTransactionDiscounts then
				addRow(IconName.Tag, UseLocalizationResult1.baseVirtualTransactionDiscountText)
			end
		else
			if VirtualTransactionDiscounts and VirtualTransactionDiscounts2 then
				addRow(IconName.Tag, if IsSupportedTrialPeriodTypeModule1 then UseLocalizationResult1.discountFeatureTextV3 else UseLocalizationResult1.discountFeatureText)
			elseif VirtualTransactionDiscounts and not VirtualTransactionDiscounts2 then
				addRow(IconName.Tag, UseLocalizationResult1.baseVirtualTransactionDiscountText)
			end
			addRow(IconName.PaintBrush, UseLocalizationResult1.customizeFeatureText)
		end
	else
		if VirtualTransactionDiscounts and typeof(VirtualTransactionDiscounts.DiscountPercent) == "number" then
			addRow(if RobloxPlusUpdateDiscountIcons then IconName.Tag else IconName.TagSparkle, UseLocalizationResult1.baseVirtualTransactionDiscountText)
		end
		if VirtualTransactionDiscounts2 and typeof(VirtualTransactionDiscounts2.DiscountPercent) == "number" and not p1.noPurchaseMethodRequired then
			addRow(if RobloxPlusUpdateDiscountIcons then IconName.TagArrowUp else IconName.TagSparkleArrowUp, UseLocalizationResult1.nextVirtualTransactionDiscountText)
		end
	end
	if FindResult and typeof(FindResult.DiscountPercent) == "number" then
		addRow(IconName.Controller, UseLocalizationResult1.privateServerDiscountText)
	end
	if FeatureConfig and FeatureConfig.IsRobuxTransferEnabled and (not FFlagRobloxPlusSheetLayoutOptionsModule or p1.showRobuxTransfer ~= false) then
		addRow(IconName.Robux, UseLocalizationResult1.robuxTransfersText)
	end
	return ReactModule.createElement(View, {
		tag = if FFlagEnablePlusReferralLandingSheet and p1.compact then "col auto-y size-full-0 align-x-left gap-small padding-top-small" elseif FFlagRobloxPlusSheetLayoutOptionsModule and p1.dense then "col auto-y size-full-0 align-x-left gap-small padding-top-small" else "col auto-y size-full-0 align-x-left gap-medium padding-top-large",
		LayoutOrder = p1.layoutOrder
	}, List)
end