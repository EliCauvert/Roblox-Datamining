-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ReactModule = require(script.Parent.Parent.Parent.Parent.React)
local OfferCheckboxRowModule = require(script.Parent.OfferCheckboxRow)
local _ = require(script.Parent.useCartPricing)

return function(p1)
	-- upvalues: ReactModule (copy), OfferCheckboxRowModule (copy)
	local CartPricing = p1.cartPricing
	local Elements = {}
	
	if not CartPricing.showCartOfferUi then
		return Elements
	end
	for LayoutOrder, CartPricingOffer in CartPricing.cartPricingOffers do
		local OfferId = CartPricingOffer.offerId
		Elements["CartPricingOffer_" .. OfferId] = ReactModule.createElement(OfferCheckboxRowModule, {
			LayoutOrder = LayoutOrder,
			label = CartPricingOffer.localizedDescription,
			isChecked = CartPricingOffer.selected,
			isDisabled = p1.isDisabled,
			expirationTimeUtc = CartPricingOffer.expirationTimeUtc,
			onActivated = function()
				-- upvalues: CartPricing (copy), OfferId (copy)
				CartPricing.toggleCartPricingOffer(OfferId)
			end
		})
	end
	return Elements
end