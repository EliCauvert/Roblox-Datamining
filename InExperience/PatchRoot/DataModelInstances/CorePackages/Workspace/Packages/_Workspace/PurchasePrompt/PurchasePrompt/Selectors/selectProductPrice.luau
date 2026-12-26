-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local GetPlayerPriceModule = require(PurchasePrompt.Utils.getPlayerPrice)
local FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow = require(Parent.SharedFlags).FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow
local SelectCartPricingOverrideModule = require(script.Parent.selectCartPricingOverride)

return function(p1)
	-- upvalues: GetPlayerPriceModule (copy), FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow (copy), SelectCartPricingOverrideModule (copy)
	local CollectibleItemInstanceId = p1.promptRequest.collectibleItemInstanceId
	local ExpectedPrice = p1.promptRequest.expectedPrice
	local PlayerPriceModule = GetPlayerPriceModule(p1.productInfo, p1.accountInfo.membershipType == 4)
	
	if CollectibleItemInstanceId and CollectibleItemInstanceId ~= "" or FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow and p1.productPayload and p1.productPayload.timedOptionDays ~= nil then
		PlayerPriceModule = ExpectedPrice
	end
	local SelectCartPricingOverrideModuleResult = SelectCartPricingOverrideModule(p1)
	
	if SelectCartPricingOverrideModuleResult ~= nil then
		PlayerPriceModule = SelectCartPricingOverrideModuleResult.priceInRobux
	end
	return PlayerPriceModule
end