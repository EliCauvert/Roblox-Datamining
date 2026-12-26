-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(p1): boolean?
	local AssetId = p1.detailsInformation.assetId
	
	if AssetId == nil then
		return nil
	else
		local Asset = p1.assets[AssetId]
		
		return Asset and Asset.parentBundleId ~= nil
	end
end