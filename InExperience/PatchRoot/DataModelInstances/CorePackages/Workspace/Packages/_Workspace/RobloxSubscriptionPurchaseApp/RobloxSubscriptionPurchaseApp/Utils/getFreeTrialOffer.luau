-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script:FindFirstAncestor("RobloxSubscriptionPurchaseApp").Models.GetRobloxSubscriptionProductsModel)

return function(p1)
	if p1 then
		local EligibleOffers = p1.EligibleOffers
		local EligibleOffer = EligibleOffers and EligibleOffers[1]
		
		return if EligibleOffer == nil or EligibleOffer.OfferType ~= "FreeTrial" then nil else EligibleOffer
	else
		return nil
	end
end