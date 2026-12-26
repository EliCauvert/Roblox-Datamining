-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local IAPExperience = script:FindFirstAncestor("IAPExperience")
local Parent = IAPExperience.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local GetIconRichTextFunction = FoundationModule.Utility.getIconRichText
local IconName = FoundationModule.Enums.IconName
local FormatNumberModule = require(IAPExperience.Utility.formatNumber)
local LocalizationService = game:GetService("LocalizationService")
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local PriceLineItemModule = require(IAPExperience.Generic.PriceLineItem)
local DiscountType = require(IAPExperience.ProductPurchase.PricingTypes).DiscountType
local IconRichText = GetIconRichTextFunction(IconName.Robux)

local function resolveLabel(Label, DiscountLabel) --[[ Line: 29 | Recovered 2 calls inlined by the compiler ]]
	return if Label == nil or Label == "" then DiscountLabel else Label
end

local function RobloxSubscriptionDiscountRow(Frame)
	-- upvalues: LocalizationService (copy), ReactModule (copy), IconRichText (copy), FormatNumberModule (copy), UseLocalizationFunction (copy), PriceLineItemModule (copy), resolveLabel (copy)
	local Discount = Frame.discount
	local RobloxLocaleId = LocalizationService.RobloxLocaleId
	local UseMemoResult = ReactModule.useMemo(function(): string
		-- upvalues: IconRichText (upval), FormatNumberModule (upval), RobloxLocaleId (copy), Discount (copy)
		return string.format("- %s %s", IconRichText, FormatNumberModule(RobloxLocaleId, Discount.amountInRobux))
	end, { RobloxLocaleId, Discount.amountInRobux })
	local IsPercentAbove = Discount.percent > 0
	local CreateElementFunction = ReactModule.createElement
	local Label = Frame.label
	local DiscountLabel = UseLocalizationFunction({
		discountLabel = if IsPercentAbove then {
			"IAPExperience.PurchasePrompt.Label.BlackbirdDiscountEligibleItems",
			discountPercentage = Discount.percent
		} else "IAPExperience.PurchasePrompt.Label.BlackbirdDiscountNoPercent"
	}).discountLabel
	
	return CreateElementFunction(PriceLineItemModule, {
		label = resolveLabel(Label, DiscountLabel),
		amount = UseMemoResult,
		LayoutOrder = Frame.LayoutOrder
	})
end

local function GenericDiscountRow(Frame)
	-- upvalues: LocalizationService (copy), ReactModule (copy), IconRichText (copy), FormatNumberModule (copy), UseLocalizationFunction (copy), PriceLineItemModule (copy), resolveLabel (copy)
	local Discount = Frame.discount
	local RobloxLocaleId = LocalizationService.RobloxLocaleId
	local UseMemoResult = ReactModule.useMemo(function(): string
		-- upvalues: IconRichText (upval), FormatNumberModule (upval), RobloxLocaleId (copy), Discount (copy)
		return string.format("- %s %s", IconRichText, FormatNumberModule(RobloxLocaleId, Discount.amountInRobux))
	end, { RobloxLocaleId, Discount.amountInRobux })
	local IsPercentAbove = Discount.percent > 0
	local CreateElementFunction = ReactModule.createElement
	local Label = Frame.label
	local DiscountLabel = UseLocalizationFunction({
		discountLabel = if IsPercentAbove then {
			"IAPExperience.PurchasePrompt.Label.GenericDiscount",
			discountPercentage = Discount.percent
		} else "IAPExperience.PurchasePrompt.Label.GenericDiscountNoPercent"
	}).discountLabel
	
	return CreateElementFunction(PriceLineItemModule, {
		label = resolveLabel(Label, DiscountLabel),
		amount = UseMemoResult,
		LayoutOrder = Frame.LayoutOrder
	})
end

local Map = {
	[DiscountType.BlackbirdSubscription] = RobloxSubscriptionDiscountRow,
	[DiscountType.RobloxPlusSubscription] = RobloxSubscriptionDiscountRow
}

return function(p1)
	-- upvalues: Map (copy), GenericDiscountRow (copy), ReactModule (copy)
	return ReactModule.createElement(Map[p1.discount.type] or GenericDiscountRow, p1)
end