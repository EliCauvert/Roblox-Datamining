-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local _ = require(PurchasePrompt.Parent.IAPExperience)
local _ = require(PurchasePrompt.types)

return function(List, p1, List1)
	local T = {}
	
	for _, Value in List1 do
		T[Value] = true
	end
	local T1 = {}
	
	for _, Value1 in p1.items or {} do
		local DiscountInformation = Value1.discountInformation
		local OfferIds = {}
		
		for _, Value2 in DiscountInformation and DiscountInformation.discounts or {} do
			local DiscountId = Value2.discountId
			
			if DiscountId ~= nil and T[DiscountId] then
				table.insert(OfferIds, DiscountId)
			end
		end
		if #OfferIds > 0 then
			T1[Value1.collectibleItemId] = { offerIds = OfferIds, priceInRobux = Value1.priceInRobux }
		end
	end
	local List2 = {}
	
	for _, Value3 in List do
		local Entry = T1[Value3.collectibleItemId]
		
		if Entry == nil then
			table.insert(List2, Value3)
		else
			local Copy = table.clone(Value3)
			Copy.offerIds = Entry.offerIds
			
			if Entry.priceInRobux ~= nil then
				Copy.agreedPriceRobux = Entry.priceInRobux
			end
			table.insert(List2, Copy)
		end
	end
	return List2
end