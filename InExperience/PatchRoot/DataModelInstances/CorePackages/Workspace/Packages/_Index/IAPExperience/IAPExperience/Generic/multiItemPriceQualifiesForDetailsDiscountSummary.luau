-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local DiscountType = require(script:FindFirstAncestor("IAPExperience").ProductPurchase.PricingTypes).DiscountType

return function(p1): boolean
	-- upvalues: DiscountType (copy)
	if not p1 then
		return false
	end
	if #p1.discounts >= 2 then
		return true
	end
	for _, Discount in p1.discounts do
		if Discount.type == DiscountType.BlackbirdSubscription or Discount.type == DiscountType.RobloxPlusSubscription then
			return true
		end
	end
	return false
end