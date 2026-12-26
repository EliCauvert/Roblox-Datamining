-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local _ = require(script:FindFirstAncestor("PurchasePrompt").Parent.IAPExperience)

return function(p1)
	local CartPricing = p1.cartPricing
	
	return if CartPricing == nil then nil else CartPricing.response
end