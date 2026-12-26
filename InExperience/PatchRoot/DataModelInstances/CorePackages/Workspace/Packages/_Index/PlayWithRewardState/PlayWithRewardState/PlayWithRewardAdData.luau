-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local PlayWithRewardExperimentDataModule = require(script:FindFirstAncestor("PlayWithRewardState").PlayWithRewardExperimentData)

return {
	new = function(AdAvailabilityResult, ProductId, ProductName, ProductImageAssetId, p1)
		-- upvalues: PlayWithRewardExperimentDataModule (copy)
		return {
			adAvailabilityResult = AdAvailabilityResult,
			productId = ProductId,
			productName = ProductName,
			productImageAssetId = ProductImageAssetId,
			experimentVariantData = PlayWithRewardExperimentDataModule.fromJsonData(p1)
		}
	end
}