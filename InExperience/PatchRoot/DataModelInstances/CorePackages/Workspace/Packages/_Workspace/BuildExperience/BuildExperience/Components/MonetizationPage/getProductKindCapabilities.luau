-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script.Parent.MonetizationPageView)
local Config = {
	GamePass = {
		priceRequiredForSale = true,
		regionalPricing = true,
		editableName = true,
		editablePrice = true
	},
	Subscription = {
		priceRequiredForSale = false,
		regionalPricing = false,
		editableName = false,
		editablePrice = false
	}
}

return function(p1)
	-- upvalues: Config (copy)
	return if p1 == nil then nil else Config[p1]
end