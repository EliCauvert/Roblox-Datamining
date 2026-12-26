-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local _ = require(script:FindFirstAncestor("BulkPurchaseApp").Store.Types)

return function(p1): number
	local NewPriceRobux = 0
	
	if p1.itemData and p1.itemStatuses then
		for _, Value in p1.itemData do
			if p1.itemStatuses[Value.id] == Enum.MarketplaceItemPurchaseStatus.Success then
				NewPriceRobux += Value.priceRobux
			end
		end
	end
	return NewPriceRobux
end