-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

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