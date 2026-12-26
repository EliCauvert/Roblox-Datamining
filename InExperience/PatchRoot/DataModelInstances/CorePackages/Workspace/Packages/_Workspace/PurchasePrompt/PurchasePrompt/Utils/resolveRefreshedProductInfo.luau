-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local MapCatalogDiscountInfoToPriceDiscountDetailsModule = require(script:FindFirstAncestor("PurchasePrompt").Utils.mapCatalogDiscountInfoToPriceDiscountDetails)

return function(p1, p2, CollectibleItemInstanceId, Days)
	-- upvalues: MapCatalogDiscountInfoToPriceDiscountDetailsModule (copy)
	if CollectibleItemInstanceId and CollectibleItemInstanceId ~= "" then
		local LowestResalePrice = nil
		
		if p2 ~= nil and p2.data ~= nil then
			for _, Entry in ipairs(p2.data) do
				if Entry.collectibleItemInstanceId == CollectibleItemInstanceId then
					LowestResalePrice = Entry.price
					break
				end
			end
		end
		if LowestResalePrice == nil and p1 ~= nil then
			LowestResalePrice = p1.lowestResalePrice
		end
		if LowestResalePrice then
			return {
				UserBasePriceInRobux = nil,
				PriceDiscountDetails = nil,
				refreshedExpectedPrice = LowestResalePrice,
				PriceInRobux = LowestResalePrice
			}
		end
	elseif Days and Days ~= 0 then
		if p1 ~= nil and p1.timedOptions then
			for _, TimedOption in ipairs(p1.timedOptions) do
				if TimedOption.days == Days then
					return {
						refreshedExpectedPrice = TimedOption.price,
						PriceInRobux = TimedOption.price,
						UserBasePriceInRobux = if TimedOption.discountInformation and TimedOption.discountInformation.originalPrice then TimedOption.discountInformation.originalPrice else TimedOption.price,
						PriceDiscountDetails = MapCatalogDiscountInfoToPriceDiscountDetailsModule(TimedOption.discountInformation)
					}
				end
			end
		end
	elseif p1 ~= nil then
		return { refreshedExpectedPrice = p1.price }
	end
	return nil
end