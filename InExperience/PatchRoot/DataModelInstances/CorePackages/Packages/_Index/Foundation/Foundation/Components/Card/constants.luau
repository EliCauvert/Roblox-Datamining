local Foundation = script:FindFirstAncestor("Foundation")
local CardDensityModule = require(Foundation.Enums.CardDensity)
local CardHeaderSizeModule = require(Foundation.Enums.CardHeaderSize)

return {
	DEFAULT_HEADER_SIZES = {
		[CardDensityModule.Compact] = CardHeaderSizeModule.Small,
		[CardDensityModule.Default] = CardHeaderSizeModule.Medium,
		[CardDensityModule.Comfortable] = CardHeaderSizeModule.Large
	}
}