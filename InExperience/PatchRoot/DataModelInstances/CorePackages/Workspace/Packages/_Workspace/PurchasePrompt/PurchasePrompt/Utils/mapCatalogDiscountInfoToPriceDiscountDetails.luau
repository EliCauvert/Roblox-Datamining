-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return function(p1)
	if type(p1) ~= "table" or type(p1.discounts) ~= "table" or #p1.discounts == 0 then
		return nil
	end
	local List = {}
	
	for _, Discount in ipairs(p1.discounts) do
		table.insert(List, {
			Type = Discount.discountCampaign or "",
			AmountInRobux = Discount.robuxDiscountAmount or 0,
			Percent = Discount.robuxDiscountPercentage or 0,
			LocalizedDiscountAttribution = Discount.localizedDiscountAttribution
		})
	end
	return List
end