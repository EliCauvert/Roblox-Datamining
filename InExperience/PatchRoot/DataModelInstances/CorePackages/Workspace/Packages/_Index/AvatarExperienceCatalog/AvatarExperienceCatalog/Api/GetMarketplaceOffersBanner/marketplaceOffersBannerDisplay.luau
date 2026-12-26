-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local _ = require(script.Parent.MarketplaceOffersBannerTypes)

return {
	getMarketplaceOffersBannerOfferDisplayTitle = function(p1)
		return p1.localizedText
	end,
	getMarketplaceOffersBannerOfferDisplayId = function(p1)
		return p1.offerId
	end,
	marketplaceOffersBannerPayloadHasRenderableOffer = function(p1): boolean
		for _, Offer in p1.offers do
			if Offer.localizedText ~= nil then
				return true
			end
		end
		return false
	end
}