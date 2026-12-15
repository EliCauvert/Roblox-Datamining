local Foundation = script:FindFirstAncestor("Foundation")
local CardDensityModule = require(Foundation.Enums.CardDensity)
local CardHeaderSizeModule = require(Foundation.Enums.CardHeaderSize)

return {
	DEFAULT_HEADER_SIZES = {
		[CardDensityModule.Compact] = CardHeaderSizeModule.Small,
		[CardDensityModule.Default] = CardHeaderSizeModule.Medium,
		[CardDensityModule.Comfortable] = CardHeaderSizeModule.Large
	},
	HEADER_SIZE_GAP = {
		[CardHeaderSizeModule.XXSmall] = "gap-medium",
		[CardHeaderSizeModule.XSmall] = "gap-medium",
		[CardHeaderSizeModule.Small] = "gap-medium",
		[CardHeaderSizeModule.Medium] = "gap-large",
		[CardHeaderSizeModule.Large] = "gap-large"
	}
}