local Foundation = script:FindFirstAncestor("Foundation")
local CardDensityModule = require(Foundation.Enums.CardDensity)
local CardHeaderSizeModule = require(Foundation.Enums.CardHeaderSize)
local CardHeightModule = require(Foundation.Enums.CardHeight)
local CardVariantModule = require(Foundation.Enums.CardVariant)
local ComposeStyleVariantModule = require(Foundation.Utility.composeStyleVariant)
local _ = require(Foundation.Providers.Style.Tokens)
local VariantsContextModule = require(Foundation.Providers.Style.VariantsContext)

local function variantsFactory(_)
	-- upvalues: CardDensityModule (copy), CardHeaderSizeModule (copy), CardVariantModule (copy), CardHeightModule (copy)
	return {
		common = {
			container = { tag = "clip" },
			content = { tag = "col auto-y" },
			children = { tag = "col gap-large size-full-0 auto-y" },
			actions = { tag = "row gap-small auto-xy" }
		},
		densities = {
			[CardDensityModule.Compact] = {
				container = { tag = "radius-medium" },
				content = { tag = "padding-medium" },
				actionsPadding = { tag = "padding-medium" },
				mediaEnd = { tag = "radius-right-medium" },
				mediaBottom = { tag = "radius-bottom-medium" }
			},
			[CardDensityModule.Default] = {
				container = { tag = "radius-large" },
				content = { tag = "padding-large" },
				actionsPadding = { tag = "padding-large" },
				mediaEnd = { tag = "radius-right-large" },
				mediaBottom = { tag = "radius-bottom-large" }
			},
			[CardDensityModule.Comfortable] = {
				container = { tag = "radius-large" },
				content = { tag = "padding-xlarge" },
				actionsPadding = { tag = "padding-xlarge" },
				mediaEnd = { tag = "radius-right-large" },
				mediaBottom = { tag = "radius-bottom-large" }
			}
		},
		headerSizes = {
			[CardHeaderSizeModule.XXSmall] = { content = { tag = "gap-medium" } },
			[CardHeaderSizeModule.XSmall] = { content = { tag = "gap-medium" } },
			[CardHeaderSizeModule.Small] = { content = { tag = "gap-medium" } },
			[CardHeaderSizeModule.Medium] = { content = { tag = "gap-large" } },
			[CardHeaderSizeModule.Large] = { content = { tag = "gap-large" } }
		},
		variants = {
			[CardVariantModule.Standard] = { container = { tag = "stroke-standard stroke-default" } },
			[CardVariantModule.Emphasis] = { container = { tag = "bg-shift-200" } }
		},
		heights = {
			[CardHeightModule.Fit] = {
				container = { tag = "size-full-0 auto-y" },
				body = { tag = "size-full-0 auto-y" }
			},
			[CardHeightModule.Fill] = {
				container = { tag = "fill self-stretch size-full-0" },
				body = { tag = "size-full" }
			}
		},
		endMedia = {
			[true] = { body = { tag = "row" }, content = { tag = "fill" } },
			[false] = {
				body = { tag = "col" },
				content = { tag = "size-full-0" }
			}
		}
	}
end

return function(p1, p2, p3, p4, p5, p6, p7, p8)
	-- upvalues: VariantsContextModule (copy), variantsFactory (copy), ComposeStyleVariantModule (copy)
	local Card = VariantsContextModule.useVariants("Card", variantsFactory, p1)
	local Density = Card.densities[p3]
	local ComposeStyleVariantModuleResult = ComposeStyleVariantModule(Card.common, Density, Card.headerSizes[p4], Card.variants[p2], Card.heights[p5], Card.endMedia[p6])
	
	if not p8 then
		ComposeStyleVariantModuleResult = ComposeStyleVariantModule(ComposeStyleVariantModuleResult, { actions = Density.actionsPadding })
	end
	ComposeStyleVariantModuleResult.media = if p6 then Density.mediaEnd elseif p7 then { tag = `size-full {Density.container.tag}` } else Density.mediaBottom
	
	return ComposeStyleVariantModuleResult
end