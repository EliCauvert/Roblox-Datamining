-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local IAPExperience = script:FindFirstAncestor("IAPExperience")
local _ = require(IAPExperience.ProductPurchase.PricingTypes)
local MultiItemPriceQualifiesForDetailsDiscountSummaryModule = require(IAPExperience.Generic.multiItemPriceQualifiesForDetailsDiscountSummary)

return function(p1)
	-- upvalues: MultiItemPriceQualifiesForDetailsDiscountSummaryModule (copy)
	if not p1 then
		return false
	end
	local BasePriceInRobux = p1.basePriceInRobux
	local PriceInRobux = p1.priceInRobux
	
	if typeof(BasePriceInRobux) ~= "number" or typeof(PriceInRobux) ~= "number" or BasePriceInRobux <= PriceInRobux then
		return false
	else
		return MultiItemPriceQualifiesForDetailsDiscountSummaryModule(p1)
	end
end