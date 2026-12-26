-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local Parent = script.Parent.Parent.Parent
local ReactModule = require(Parent.Parent.React)
local _ = require(Parent.Generic.ProductDetailsContainer)
local _ = require(script.Parent.aggregateCartPricingForMultiItem)
local _ = require(script.Parent.cartPricingResponseLineItem)
local DeriveCartPricingViewModule = require(script.Parent.deriveCartPricingView)
local UnifiedPurchaseModalTypeEnumModule = require(Parent.Enums.UnifiedPurchaseModalTypeEnum)
local _ = require(Parent.ProductPurchase.PricingTypes)

return function(p1)
	-- upvalues: ReactModule (copy), DeriveCartPricingViewModule (copy), UnifiedPurchaseModalTypeEnumModule (copy)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: DeriveCartPricingViewModule (upval), p1 (copy)
		return DeriveCartPricingViewModule(p1.cartPricingResponse)
	end, { p1.cartPricingResponse })
	local T = if UseMemoResult == nil then {} else UseMemoResult.offers
	local Data = if UseMemoResult == nil or not UseMemoResult.hasSavings then nil else {
		subtotalRobux = UseMemoResult.originalPrice,
		totalRobux = UseMemoResult.priceAfterDiscount,
		savingsRobux = UseMemoResult.originalPrice - UseMemoResult.priceAfterDiscount,
		itemCount = UseMemoResult.itemCount
	}
	local PriceWithoutOffersDiscounts = if UseMemoResult == nil then nil else UseMemoResult.priceWithoutOffersDiscounts
	local PriceAfterDiscount = if UseMemoResult == nil then nil else UseMemoResult.priceAfterDiscount
	local IsPurchaseModalTypeMatch = p1.purchaseModalType == UnifiedPurchaseModalTypeEnumModule.MultiItem
	local HasData: boolean = Data ~= nil or #T > 0
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: HasData (copy), Data (copy), UseMemoResult (copy)
		return if HasData and Data ~= nil and UseMemoResult ~= nil then {
			basePriceInRobux = Data.subtotalRobux,
			priceInRobux = Data.totalRobux,
			discounts = UseMemoResult.discounts
		} else nil
	end, { HasData, Data, UseMemoResult })
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: HasData (copy), Data (copy), p1 (copy), UseMemoResult1 (copy)
		return if HasData and Data ~= nil then {
			model = p1.product.model,
			itemIcon = p1.product.itemIcon,
			itemName = p1.product.itemName,
			itemRobuxCost = Data.totalRobux,
			itemPrice = UseMemoResult1 or p1.product.itemPrice,
			itemDisplayPrice = p1.product.itemDisplayPrice,
			badgeType = p1.product.badgeType
		} else p1.product
	end, { p1.product, HasData, Data, UseMemoResult1 })
	local ItemPrice = UseMemoResult2.itemPrice
	
	return {
		cartAggregate = Data,
		priceWithoutOffersDiscounts = PriceWithoutOffersDiscounts,
		priceAfterOffersDiscounts = PriceAfterDiscount,
		shouldHideLookProductDetails = IsPurchaseModalTypeMatch,
		cartPricingOffers = T,
		showCartOfferUi = HasData,
		mergedProductForDetails = UseMemoResult2,
		mergedProductItemPrice = ItemPrice,
		mergedProductPriceInRobux = if ItemPrice then ItemPrice.priceInRobux else UseMemoResult2.itemRobuxCost,
		displayItemPriceForMultiItem = HasData and UseMemoResult1 or p1.product.itemPrice,
		cartPricingSavingsSummary = if HasData and UseMemoResult ~= nil then UseMemoResult.savingsSummary else nil,
		toggleCartPricingOffer = ReactModule.useCallback(function(OfferId)
			-- upvalues: p1 (copy), T (copy)
			local OnCartOfferAppliedChangedFunction: (any, any) -> () = p1.onCartOfferAppliedChanged
			
			if OnCartOfferAppliedChangedFunction == nil then return end
			local OfferIds = {}
			local Flag = true
			
			for _, Value in T do
				if not (if Value.offerId == OfferId then not Value.selected else Value.selected) then
					table.insert(OfferIds, Value.offerId)
					Flag = false
				end
			end
			OnCartOfferAppliedChangedFunction(Flag, OfferIds)
		end, { T, p1.onCartOfferAppliedChanged })
	}
end