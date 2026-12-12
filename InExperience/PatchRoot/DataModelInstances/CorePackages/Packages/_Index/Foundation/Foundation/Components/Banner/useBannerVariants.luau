local Foundation = script:FindFirstAncestor("Foundation")
local CardHeaderSizeModule = require(Foundation.Enums.CardHeaderSize)
local InputSizeModule = require(Foundation.Enums.InputSize)
local ComposeStyleVariantModule = require(Foundation.Utility.composeStyleVariant)
local _ = require(Foundation.Providers.Style.Tokens)
local VariantsContextModule = require(Foundation.Providers.Style.VariantsContext)

local function variantsFactory(_)
	-- upvalues: CardHeaderSizeModule (copy), InputSizeModule (copy)
	return {
		viewportSizes = {
			[true] = {
				sizing = {
					headerSize = CardHeaderSizeModule.XSmall,
					actionSize = InputSizeModule.XSmall
				}
			},
			[false] = {
				sizing = {
					headerSize = CardHeaderSizeModule.Small,
					actionSize = InputSizeModule.Small
				}
			}
		}
	}
end

return function(p1, p2)
	-- upvalues: VariantsContextModule (copy), variantsFactory (copy), ComposeStyleVariantModule (copy)
	return ComposeStyleVariantModule(VariantsContextModule.useVariants("Banner", variantsFactory, p1).viewportSizes[p2])
end