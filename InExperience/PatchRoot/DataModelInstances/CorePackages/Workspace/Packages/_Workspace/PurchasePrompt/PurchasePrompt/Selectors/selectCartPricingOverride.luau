-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local DeriveCartPricingViewFunction = require(PurchasePrompt.Parent.IAPExperience).deriveCartPricingView
local ProductTypeEnum = require(PurchasePrompt.types).ProductTypeEnum
local RequestTypeModule = require(PurchasePrompt.Enums.RequestType)

local function isCartPricingKind(p1, GamePass): boolean
	-- upvalues: ProductTypeEnum (copy), RequestTypeModule (copy)
	if type(p1) == "table" then
		local Kind = p1.kind
		
		if Kind == ProductTypeEnum.Asset or Kind == ProductTypeEnum.Bundle or Kind == ProductTypeEnum.Look then
			return true
		end
	end
	return GamePass == RequestTypeModule.GamePass or GamePass == RequestTypeModule.Product
end

return function(p1)
	-- upvalues: ProductTypeEnum (copy), RequestTypeModule (copy), DeriveCartPricingViewFunction (copy)
	if p1 == nil then
		return nil
	end
	local ProductPayload = p1.productPayload
	local RequestType = p1.promptRequest and p1.promptRequest.requestType
	local Flag = false
	local IsRequestTypeMatch = nil
	
	if type(ProductPayload) == "table" then
		local Kind = ProductPayload.kind
		
		if Kind == ProductTypeEnum.Asset or Kind == ProductTypeEnum.Bundle or Kind == ProductTypeEnum.Look then
			IsRequestTypeMatch = true
		else
			Flag = true
		end
	else
		Flag = true
	end
	if Flag then
		IsRequestTypeMatch = RequestType == RequestTypeModule.GamePass or RequestType == RequestTypeModule.Product
	end
	if not IsRequestTypeMatch then
		return nil
	end
	local CartPricing = p1.cartPricing
	
	if CartPricing == nil then
		return nil
	else
		local DeriveCartPricingViewResult = DeriveCartPricingViewFunction(CartPricing.response)
		
		return if DeriveCartPricingViewResult == nil then nil else {
			priceInRobux = DeriveCartPricingViewResult.priceAfterDiscount,
			basePriceInRobux = DeriveCartPricingViewResult.originalPrice
		}
	end
end