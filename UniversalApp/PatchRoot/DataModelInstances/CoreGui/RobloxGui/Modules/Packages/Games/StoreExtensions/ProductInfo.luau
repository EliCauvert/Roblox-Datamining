local _ = script:FindFirstAncestor("Games").Parent

return {
	create = function(_)
		return {
			fromResponse = function(p1, _)
				local t = {}
				local Data = if type(p1) == "table" then p1.data else nil
				
				if type(Data) == "table" then
					for _, entry in Data do
						if type(entry) == "table" then
							local IsBoolean: boolean = entry.fiatPurchaseData ~= nil and (type(entry.universeId) == "number" and type(entry.isForSale) == "boolean")
							
							if type(entry.universeId) == "number" and (type(entry.isForSale) == "boolean" and (type(entry.productId) == "number" and type(entry.price) == "number")) and type(entry.sellerId) == "number" or IsBoolean then
								local config = {
									universeId = tostring(entry.universeId),
									isForSale = entry.isForSale,
									productId = entry.productId,
									price = entry.price,
									sellerId = entry.sellerId
								}
								
								if entry.fiatPurchaseData then
									config.localizedFiatPrice = entry.fiatPurchaseData.localizedFiatPrice
									config.fiatBasePriceId = entry.fiatPurchaseData.basePriceId
								end
								t[config.universeId] = config
							end
						end
					end
				end
				return t
			end
		}
	end
}