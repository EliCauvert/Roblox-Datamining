-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script:FindFirstAncestor("GameTile").GameTileTypes)

return {
	getWideImageAssetId = function(p1)
		return if p1 and p1.primaryMediaAsset and p1.primaryMediaAsset.wideImageAssetId and p1.primaryMediaAsset.wideImageAssetId ~= "" then p1.primaryMediaAsset.wideImageAssetId else nil
	end
}