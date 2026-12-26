-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local DeriveCartPricingViewFunction = require(script:FindFirstAncestor("PurchasePrompt").Parent.IAPExperience).deriveCartPricingView

return function(p1)
	-- upvalues: DeriveCartPricingViewFunction (copy)
	local DeriveCartPricingViewResult = DeriveCartPricingViewFunction(p1)
	
	return if DeriveCartPricingViewResult == nil then {} else DeriveCartPricingViewResult.selectedOfferIds
end