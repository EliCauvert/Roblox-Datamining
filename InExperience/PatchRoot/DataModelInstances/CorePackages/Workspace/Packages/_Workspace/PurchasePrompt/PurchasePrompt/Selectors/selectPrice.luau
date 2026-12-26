-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local _ = require(PurchasePrompt.Parent.IAPExperience)
local FFlagFixResaleDisplayPriceModule = require(PurchasePrompt.Flags.FFlagFixResaleDisplayPrice)
local SelectCartPricingOverrideModule = require(script.Parent.selectCartPricingOverride)

return function(p1)
	-- upvalues: FFlagFixResaleDisplayPriceModule (copy), SelectCartPricingOverrideModule (copy)
	local ProductInfo = p1.productInfo
	local Price = ProductInfo.price or 0
	local BasePrice = ProductInfo.basePrice or Price
	local PriceDiscountDetails = ProductInfo.priceDiscountDetails or {}
	
	if FFlagFixResaleDisplayPriceModule and p1.promptRequest then
		local CollectibleItemInstanceId = p1.promptRequest.collectibleItemInstanceId
		
		if CollectibleItemInstanceId and CollectibleItemInstanceId ~= "" then
			local ExpectedPrice = p1.promptRequest.expectedPrice
			
			if ExpectedPrice ~= nil then
				Price = ExpectedPrice
				BasePrice = ExpectedPrice
			end
		end
	end
	local SelectCartPricingOverrideModuleResult = SelectCartPricingOverrideModule(p1)
	
	if SelectCartPricingOverrideModuleResult ~= nil then
		Price = SelectCartPricingOverrideModuleResult.priceInRobux
		
		if SelectCartPricingOverrideModuleResult.basePriceInRobux ~= nil then
			BasePrice = SelectCartPricingOverrideModuleResult.basePriceInRobux
		end
	end
	return {
		priceInRobux = Price,
		basePriceInRobux = BasePrice,
		discounts = PriceDiscountDetails,
		savingsSummaryOverride = ProductInfo.savingsSummaryOverride
	}
end