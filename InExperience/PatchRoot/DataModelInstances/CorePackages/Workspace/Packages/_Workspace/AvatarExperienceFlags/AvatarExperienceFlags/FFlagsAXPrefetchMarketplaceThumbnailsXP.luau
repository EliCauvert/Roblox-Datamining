-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FFlagAXStrictCheckForPrefetchMarketplaceModule = require(script.Parent.FFlagAXStrictCheckForPrefetchMarketplace)

return {
	UserIsInTreatment = FFlagAXStrictCheckForPrefetchMarketplaceModule and game:DefineFastFlag("AXPrefetchMarketplaceThumbnailsXPV4", false),
	UserIsInExperiment = FFlagAXStrictCheckForPrefetchMarketplaceModule and game:DefineFastFlag("AXPrefetchMarketplaceThumbnailsXPExposureV4", false)
}