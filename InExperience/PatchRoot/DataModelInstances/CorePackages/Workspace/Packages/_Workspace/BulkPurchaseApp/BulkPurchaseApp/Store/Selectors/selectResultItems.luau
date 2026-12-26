-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local _ = require(script:FindFirstAncestor("BulkPurchaseApp").Store.Types)

local function getMarketPlaceProductTypeFromItemType(Type) --[[ Line: 8 | Recovered 1 call inlined by the compiler ]]
	return if Type == "AvatarBundle" then Enum.MarketplaceProductType.AvatarBundle else Enum.MarketplaceProductType.AvatarAsset
end

return function(p1)
	-- upvalues: getMarketPlaceProductTypeFromItemType (copy)
	local List = {}
	
	if p1.itemData then
		for _, Value in p1.itemData do
			table.insert(List, {
				id = Value.id,
				type = getMarketPlaceProductTypeFromItemType(Value.type),
				status = p1.itemStatuses and p1.itemStatuses[Value.id] or Enum.MarketplaceItemPurchaseStatus.SystemError
			})
		end
	end
	return List
end