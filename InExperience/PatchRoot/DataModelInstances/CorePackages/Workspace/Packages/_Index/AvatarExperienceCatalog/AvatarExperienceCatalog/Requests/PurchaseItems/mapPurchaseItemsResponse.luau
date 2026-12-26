-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local GetTryOnItemReducerKeyFunction = require(script:FindFirstAncestor("AvatarExperienceCatalog").Parent.AvatarExperienceCommon).Utils.getTryOnItemReducerKey

return function(p1)
	-- upvalues: GetTryOnItemReducerKeyFunction (copy)
	local LineItems = {}
	
	for _, FulfillmentGroup in p1.fulfillmentGroups do
		for _, LineItem in FulfillmentGroup.lineItems do
			local AssetId = if LineItem.assetId then LineItem.assetId else LineItem.bundleId
			local Name = if LineItem.assetId then Enum.AvatarItemType.Asset.Name else Enum.AvatarItemType.Bundle.Name
			
			if AssetId and Name then
				LineItems[GetTryOnItemReducerKeyFunction(AssetId, Name)] = {
					collectibleProductId = LineItem.collectibleProductId,
					agreedPriceRobux = LineItem.agreedPriceRobux,
					assetId = LineItem.assetId,
					bundleId = LineItem.bundleId,
					status = LineItem.status,
					errorReason = LineItem.errorReason
				}
			end
		end
	end
	return { status = p1.status, lineItems = LineItems }
end